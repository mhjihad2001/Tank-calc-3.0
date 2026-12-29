import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import '../../core/utils/formatters.dart';
import '../../domain/engines/coefficient_table.dart';
import '../../domain/engines/csv_export.dart';
import '../../domain/engines/production_engine.dart';
import '../../domain/engines/report_document.dart';
import '../../domain/entities/operations.dart';
import '../../domain/entities/process.dart';
import '../../domain/entities/tank.dart';
import 'process_common.dart';

class _Row {
  _Row(this.tank, this.role, this.group);
  final Tank tank;
  TankRole role;
  final TextEditingController group;
  ReadingMode mode = ReadingMode.volume;
  final opening = TextEditingController();
  final closing = TextEditingController();
  final openingVol = TextEditingController();
  final closingVol = TextEditingController();
  final received = TextEditingController();
  final delivered = TextEditingController();
  final internal = TextEditingController();
  final blendingOut = TextEditingController();
  final temp = TextEditingController();
  final density = TextEditingController();

  Map<String, dynamic> toDraft() => {
    'tankId': tank.id,
    'role': role.code,
    'group': group.text,
    'mode': mode.code,
    'opening': opening.text,
    'closing': closing.text,
    'openingVol': openingVol.text,
    'closingVol': closingVol.text,
    'received': received.text,
    'delivered': delivered.text,
    'internal': internal.text,
    'blendingOut': blendingOut.text,
    'temp': temp.text,
    'density': density.text,
  };

  void applyDraft(Map<String, dynamic> d) {
    role = TankRole.fromCode(d['role'] as String?);
    group.text = '${d['group'] ?? group.text}';
    mode = ReadingMode.fromCode(d['mode'] as String?);
    opening.text = '${d['opening'] ?? ''}';
    closing.text = '${d['closing'] ?? ''}';
    openingVol.text = '${d['openingVol'] ?? ''}';
    closingVol.text = '${d['closingVol'] ?? ''}';
    received.text = '${d['received'] ?? ''}';
    delivered.text = '${d['delivered'] ?? ''}';
    internal.text = '${d['internal'] ?? ''}';
    blendingOut.text = '${d['blendingOut'] ?? ''}';
    temp.text = '${d['temp'] ?? ''}';
    density.text = '${d['density'] ?? ''}';
  }
}

/// Production & ERP: daily feed/product balance (Option A/B loss),
/// ERP rows derived from product groups, CSV export, saved days.
/// The Dip/Volume toggle per tank is authoritative.
class ProductionScreen extends StatefulWidget {
  const ProductionScreen({super.key, this.initialDraftPayload});

  final String? initialDraftPayload;

  @override
  State<ProductionScreen> createState() => _ProductionScreenState();
}

class _ProductionScreenState extends State<ProductionScreen> {
  List<_Row> _rows = const [];
  List<ProductionDay> _days = const [];
  CalculationBasis _basis = CalculationBasis.natural;
  final _date = TextEditingController(text: todayStr());
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final services = AppServices.of(context);
    final tanks = await services.repository.listTanks();
    final products = await services.repository.listProducts();
    final days = await services.process.listProductionDays();
    if (!mounted) return;
    final productById = {for (final p in products) p.id: p};
    setState(() {
      _rows = [
        for (final t in tanks)
          _Row(
            t,
            switch (t.type) {
              TankType.feed => TankRole.feed,
              TankType.blending => TankRole.blending,
              TankType.n2Storage => TankRole.excluded,
              TankType.product => TankRole.product,
            },
            TextEditingController(
              text: productById[t.productId]?.erpReportGroup ?? 'Other',
            ),
          ),
      ];
      _days = days;
      _loaded = true;
    });
    final payload =
        widget.initialDraftPayload ??
        (await services.operations.getDraft('production_erp', ''))?.payloadJson;
    if (payload != null && mounted) _applyDraft(payload);
  }

  void _applyDraft(String payloadJson) {
    try {
      final d = jsonDecode(payloadJson) as Map<String, dynamic>;
      setState(() {
        _date.text = '${d['date'] ?? _date.text}';
        _basis = d['basis'] == 'AT_30C'
            ? CalculationBasis.at30
            : CalculationBasis.natural;
        final rows = d['rows'];
        if (rows is List) {
          for (final raw in rows.whereType<Map<String, dynamic>>()) {
            final row = _rows
                .where((r) => r.tank.id == raw['tankId'])
                .firstOrNull;
            row?.applyDraft(raw);
          }
        }
      });
    } on FormatException {
      // Corrupt draft: start fresh.
    }
  }

  void _autosave() {
    unawaited(
      AppServices.of(context).operations.saveDraft(
        SavedDraft(
          id: 'draft-production',
          moduleKey: 'production_erp',
          moduleTitle: 'Production & ERP',
          payloadJson: jsonEncode({
            'date': _date.text,
            'basis': _basis.code,
            'rows': [for (final r in _rows) r.toDraft()],
          }),
        ),
      ),
    );
    setState(() {});
  }

  ProductionResult _compute() {
    final inputs = [
      for (final r in _rows)
        ProductionTankInput(
          tankName: r.tank.name,
          role: r.role,
          groupCode: r.group.text.trim().isEmpty
              ? 'Other'
              : r.group.text.trim(),
          mode: r.mode,
          openingDipMm: parseNum(r.opening),
          closingDipMm: parseNum(r.closing),
          openingVolumeLiters: parseNum(r.openingVol),
          closingVolumeLiters: parseNum(r.closingVol),
          calibrationRows: r.tank.calibrationRows,
          receivedLiters: parseNumOr0(r.received),
          deliveredLiters: parseNumOr0(r.delivered),
          internalUsedLiters: parseNumOr0(r.internal),
          blendingOutLiters: parseNumOr0(r.blendingOut),
          tempC: parseNum(r.temp),
          density15KgL: _densityKgL(r),
          density30KgL: _densityKgL(r),
          maxVolumeLiters: r.tank.maxVolumeLiters,
        ),
    ];
    // ERP rows: one standard row per product group, blending groups
    // as blending rows with blended-in from blending-out totals.
    final groups = <String, List<_Row>>{};
    for (final r in _rows) {
      if (r.role == TankRole.product || r.role == TankRole.blending) {
        groups.putIfAbsent(r.group.text.trim(), () => []).add(r);
      }
    }
    final totalBlendingOut = _rows.fold(
      0.0,
      (s, r) => s + parseNumOr0(r.blendingOut),
    );
    final erpRows = [
      for (final entry in groups.entries)
        ErpRowConfigInput(
          itemCode: entry.key.toUpperCase(),
          itemName: entry.key,
          rowType: entry.value.every((r) => r.role == TankRole.blending)
              ? ErpRowType.blending
              : ErpRowType.standard,
          assignedTankNames: [for (final r in entry.value) r.tank.name],
          blendedInLiters: entry.value.every((r) => r.role == TankRole.blending)
              ? totalBlendingOut
              : 0,
        ),
    ];
    return ProductionEngine.compute(
      tanks: inputs,
      basis: _basis,
      erpRows: erpRows,
    );
  }

  double? _densityKgL(_Row r) {
    final v = parseNum(r.density);
    if (v == null) return null;
    return v > 2.5 ? v / 1000 : v;
  }

  Future<void> _save(ProductionResult result) async {
    final services = AppServices.of(context);
    final dateStr = _date.text.trim();
    if (dateStr.length != 10) {
      showSnack(context, 'Date must be yyyy-MM-dd.');
      return;
    }
    await services.process.saveProductionDay(
      ProductionDay(
        id: 'prod-day-$dateStr-${_basis.code}',
        dateStr: dateStr,
        basis: _basis.code,
        totalFeedLiters: result.totalFeed,
        totalProductLiters: result.totalChangeB,
        lossPercent: result.lossPercentB,
        payloadJson: jsonEncode({
          'dateStr': dateStr,
          'basis': _basis.code,
          'rows': [for (final r in _rows) r.toDraft()],
          'totalFeed': result.totalFeed,
          'totalProductA': result.totalProductA,
          'totalChangeB': result.totalChangeB,
          'lossPercentA': result.lossPercentA,
          'lossPercentB': result.lossPercentB,
          'groupProduction': result.groupProduction,
          'warnings': result.warnings,
        }),
      ),
    );
    final days = await services.process.listProductionDays();
    if (!mounted) return;
    setState(() => _days = days);
    showSnack(context, 'Production day $dateStr saved.');
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return Scaffold(
        appBar: AppBar(title: const Text('Production & ERP')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final result = _compute();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Production & ERP'),
        actions: [
          ReportExportButton(
            document: ReportDocuments.production(
              result,
              dateStr: _date.text.trim(),
            ),
            csv: CsvExport.productionReport(result, dateStr: _date.text.trim()),
          ),
          IconButton(
            tooltip: 'Save day',
            icon: const Icon(Icons.save_outlined),
            onPressed: () => _save(result),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: NumField(
                  controller: _date,
                  label: 'Date (yyyy-MM-dd)',
                  onChanged: (_) => _autosave(),
                ),
              ),
              const SizedBox(width: 12),
              SegmentedButton<CalculationBasis>(
                segments: const [
                  ButtonSegment(
                    value: CalculationBasis.natural,
                    label: Text('Natural'),
                  ),
                  ButtonSegment(
                    value: CalculationBasis.at30,
                    label: Text('30 °C'),
                  ),
                ],
                selected: {_basis},
                onSelectionChanged: (s) {
                  _basis = s.single;
                  _autosave();
                },
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (_rows.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  'No tanks in Tank Master yet. Add tanks (or import a '
                  'backup) and they will appear here.',
                ),
              ),
            ),
          for (final row in _rows) _rowCard(row, result),
          WarningsBox(warnings: result.warnings),
          SectionCard(
            title: 'Balance (${_basis.label})',
            children: [
              _line(
                'Total feed processed',
                Formatters.liters(result.totalFeed),
              ),
              _line(
                'Total product A (excl. blending tanks)',
                Formatters.liters(result.totalProductA),
              ),
              _line(
                'Loss A',
                '${Formatters.liters(result.lossA)} '
                    '(${result.lossPercentA.toStringAsFixed(2)}%)',
              ),
              _line('Total change B', Formatters.liters(result.totalChangeB)),
              _line(
                'Loss B',
                '${Formatters.liters(result.lossB)} '
                    '(${result.lossPercentB.toStringAsFixed(2)}%)',
              ),
              const Divider(),
              for (final e in result.groupProduction.entries)
                _line('Production ${e.key}', Formatters.liters(e.value)),
            ],
          ),
          if (result.erpRows.isNotEmpty)
            SectionCard(
              title: 'ERP rows',
              children: [
                for (final r in result.erpRows)
                  ListTile(
                    dense: true,
                    title: Text('${r.config.itemCode} — ${r.config.itemName}'),
                    subtitle: Text(
                      'Open ${Formatters.liters(r.openingStock)} · '
                      'Prod ${Formatters.liters(r.productionOrReceived)}'
                      '${r.productionDerived ? ' (derived)' : ''} · '
                      'Delivered ${Formatters.liters(r.delivered)} · '
                      'Closing ${Formatters.liters(r.closingStock)} · '
                      'Physical ${Formatters.liters(r.physicalStock)} · '
                      'Diff ${Formatters.liters(r.difference)}',
                    ),
                    trailing: r.hasDifference
                        ? const Icon(Icons.warning_amber, color: Colors.orange)
                        : null,
                  ),
              ],
            ),
          if (_days.isNotEmpty)
            SectionCard(
              title: 'Saved production days',
              children: [
                for (final d in _days)
                  ListTile(
                    dense: true,
                    title: Text('${d.dateStr} (${d.basis})'),
                    subtitle: Text(
                      'Feed ${d.totalFeedLiters == null ? '—' : Formatters.liters(d.totalFeedLiters!)} · '
                      'Loss ${d.lossPercent?.toStringAsFixed(2) ?? '—'}%',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () async {
                        final services = AppServices.of(context);
                        if (!await confirmDelete(
                          context,
                          'production day ${d.dateStr}',
                        )) {
                          return;
                        }
                        if (!context.mounted) return;
                        await services.process.deleteProductionDay(d.id);
                        final days = await services.process
                            .listProductionDays();
                        if (mounted) setState(() => _days = days);
                      },
                    ),
                  ),
              ],
            ),
          const Text(
            'Coefficient tables: refinery VCC (by density @30) for '
            'product/blending tanks, VCF30 (by density @15) for feed '
            'tanks on the 30 °C basis.',
            style: TextStyle(fontSize: 12),
          ),
          Text(
            'VCC rows: ${CoefficientTable.defaultVcc.length}, '
            'VCF30 rows: ${CoefficientTable.defaultVcf30.length}.',
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _line(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      children: [
        Expanded(child: Text(label)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    ),
  );

  Widget _rowCard(_Row row, ProductionResult result) {
    final tankResult = result.tanks
        .where((t) => t.input.tankName == row.tank.name)
        .firstOrNull;
    return SectionCard(
      title: row.tank.name,
      children: [
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<TankRole>(
                initialValue: row.role,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Role',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                items: [
                  for (final role in TankRole.values)
                    DropdownMenuItem(value: role, child: Text(role.label)),
                ],
                onChanged: (v) {
                  if (v != null) row.role = v;
                  _autosave();
                },
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: NumField(
                controller: row.group,
                label: 'Group (ERP)',
                onChanged: (_) => _autosave(),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SegmentedButton<ReadingMode>(
          segments: const [
            ButtonSegment(value: ReadingMode.dip, label: Text('Dip (mm)')),
            ButtonSegment(value: ReadingMode.volume, label: Text('Volume (L)')),
          ],
          selected: {row.mode},
          onSelectionChanged: (s) {
            row.mode = s.single;
            _autosave();
          },
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: NumField(
                controller: row.mode == ReadingMode.dip
                    ? row.opening
                    : row.openingVol,
                label: row.mode == ReadingMode.dip
                    ? 'Opening dip (mm)'
                    : 'Opening volume (L)',
                onChanged: (_) => _autosave(),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: NumField(
                controller: row.mode == ReadingMode.dip
                    ? row.closing
                    : row.closingVol,
                label: row.mode == ReadingMode.dip
                    ? 'Closing dip (mm)'
                    : 'Closing volume (L)',
                onChanged: (_) => _autosave(),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            if (row.role == TankRole.feed)
              Expanded(
                child: NumField(
                  controller: row.received,
                  label: 'Received (L)',
                  onChanged: (_) => _autosave(),
                ),
              ),
            if (row.role != TankRole.feed) ...[
              Expanded(
                child: NumField(
                  controller: row.delivered,
                  label: 'Delivered (L)',
                  onChanged: (_) => _autosave(),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: NumField(
                  controller: row.internal,
                  label: 'Internal (L)',
                  onChanged: (_) => _autosave(),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: NumField(
                  controller: row.blendingOut,
                  label: 'Blending out (L)',
                  onChanged: (_) => _autosave(),
                ),
              ),
            ],
          ],
        ),
        if (_basis == CalculationBasis.at30) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: NumField(
                  controller: row.temp,
                  label: 'Temp (°C)',
                  onChanged: (_) => _autosave(),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: NumField(
                  controller: row.density,
                  label: row.role == TankRole.feed
                      ? 'Density @15 (kg/L or kg/m³)'
                      : 'Density @30 (kg/L or kg/m³)',
                  onChanged: (_) => _autosave(),
                ),
              ),
            ],
          ),
        ],
        if (tankResult != null) ...[
          const SizedBox(height: 8),
          Text(
            tankResult.isValid
                ? 'Opening ${Formatters.liters(tankResult.openingVolume ?? 0)} · '
                      'Closing ${Formatters.liters(tankResult.closingVolume ?? 0)} · '
                      '${row.role == TankRole.feed ? 'Processed' : 'Produced'} '
                      '${Formatters.liters(tankResult.processedOrProduced ?? 0)}'
                      '${tankResult.ullageLiters == null ? '' : ' · Ullage ${Formatters.liters(tankResult.ullageLiters!)}'}'
                : tankResult.errors.join('\n'),
            style: TextStyle(
              fontSize: 12,
              color: tankResult.isValid ? null : Colors.red,
            ),
          ),
        ],
      ],
    );
  }
}
