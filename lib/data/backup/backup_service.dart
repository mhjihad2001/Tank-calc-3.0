import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../../domain/engines/calibration_engine.dart';
import '../../domain/entities/operations.dart';
import '../../domain/entities/process.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/tank.dart';

class BackupException implements Exception {
  const BackupException(this.code, this.message);
  final String code;
  final String message;
  @override
  String toString() => 'BackupException($code): $message';
}

class BackupPreview {
  const BackupPreview({
    required this.schemaVersion,
    required this.createdAt,
    required this.tanks,
    required this.products,
    required this.calibrationRows,
    required this.tanksWithoutCalibration,
    required this.warnings,
    this.bulkDipSheets = const [],
    this.transferLogs = const [],
    this.blendPrograms = const [],
    this.drafts = const [],
    this.process = const ProcessData(),
  });
  final int schemaVersion;
  final String createdAt;
  final List<Tank> tanks;
  final List<Product> products;
  final int calibrationRows;
  final int tanksWithoutCalibration;
  final List<String> warnings;

  /// Step 3 operations sections (old backup + new export).
  final List<BulkDipSheet> bulkDipSheets;
  final List<TransferLog> transferLogs;
  final List<BlendProgram> blendPrograms;
  final List<SavedDraft> drafts;

  /// Step 4 process/reporting sections.
  final ProcessData process;
}

/// Old-app backup migration + new backup export.
///
/// Old format (BackupManager.kt): `{app:"TankCalc", schemaVersion:2,
/// createdAt, deviceInfo, manifest, checksum, data:{tanks, calibration:
/// {dip:{tankName:[[dipMm,vol],...]}, fraction:{...}, n2:{...}},
/// products, settings, ...}}` where checksum = SHA-256 hex of the
/// Moshi-serialized `data` payload. Because the payload is embedded
/// verbatim in the file, we checksum the raw `data` JSON span exactly
/// as written — no need to reproduce Moshi's serializer.
///
/// Unlike the old app, validation is ENFORCED before anything is
/// applied: app name, schema version and checksum must all pass.
/// Settings from a backup are never imported (they carried the old
/// password hash and update/cloud URLs — a redirect vector).
abstract final class BackupService {
  static const supportedSchemas = {2, 3};
  static const currentSchema = 3;

  static String sha256Hex(String input) =>
      sha256.convert(utf8.encode(input)).toString();

  /// Extracts the raw JSON text of the top-level `data` value.
  static String? rawDataSpan(String json) {
    final keyIndex = json.indexOf('"data"');
    if (keyIndex < 0) return null;
    var i = json.indexOf(':', keyIndex);
    if (i < 0) return null;
    i++;
    while (i < json.length && ' \t\n\r'.contains(json[i])) {
      i++;
    }
    if (i >= json.length || json[i] != '{') return null;
    final start = i;
    var depth = 0;
    var inString = false;
    var escaped = false;
    for (; i < json.length; i++) {
      final c = json[i];
      if (inString) {
        if (escaped) {
          escaped = false;
        } else if (c == r'\') {
          escaped = true;
        } else if (c == '"') {
          inString = false;
        }
        continue;
      }
      if (c == '"') inString = true;
      if (c == '{' || c == '[') depth++;
      if (c == '}' || c == ']') {
        depth--;
        if (depth == 0) return json.substring(start, i + 1);
      }
    }
    return null;
  }

  static BackupPreview parseAndValidate(String jsonText) {
    final Object? decoded;
    try {
      decoded = jsonDecode(jsonText);
    } on FormatException catch (e) {
      throw BackupException('invalid_json', 'Not valid JSON: ${e.message}');
    }
    if (decoded is! Map<String, dynamic>) {
      throw const BackupException(
        'invalid_json',
        'Backup root must be an object.',
      );
    }
    final app = decoded['app'];
    if (app != 'TankCalc') {
      throw BackupException(
        'wrong_app',
        'Not a TankCalc backup (app is "$app").',
      );
    }
    final schema = decoded['schemaVersion'];
    if (schema is! int || !supportedSchemas.contains(schema)) {
      throw BackupException(
        'unsupported_schema',
        'Unsupported backup schemaVersion: $schema '
            '(supported: ${supportedSchemas.join(', ')}).',
      );
    }
    final checksum = decoded['checksum'];
    final span = rawDataSpan(jsonText);
    if (checksum is! String || span == null) {
      throw const BackupException(
        'missing_checksum',
        'Backup has no checksum/data payload to verify.',
      );
    }
    if (sha256Hex(span).toLowerCase() != checksum.toLowerCase()) {
      throw const BackupException(
        'checksum_mismatch',
        'Checksum mismatch — file is corrupted or was modified. '
            'Import refused.',
      );
    }
    final data = decoded['data'];
    if (data is! Map<String, dynamic>) {
      throw const BackupException('invalid_payload', 'Missing data payload.');
    }
    return _convert(schema, '${decoded['createdAt'] ?? ''}', data);
  }

  static double? _num(Object? v) =>
      v is num && v.isFinite ? v.toDouble() : null;

  static BackupPreview _convert(
    int schema,
    String createdAt,
    Map<String, dynamic> data,
  ) {
    final warnings = <String>[];
    final products = <Product>[];
    final rawProducts = data['products'];
    if (rawProducts is List) {
      for (final raw in rawProducts) {
        if (raw is! Map) continue;
        final name = '${raw['name'] ?? ''}'.trim();
        if (name.isEmpty) continue;
        products.add(
          Product(
            id: '${raw['id'] ?? 'prod-$name'}',
            name: name,
            shortCode: '${raw['shortCode'] ?? name}'.trim().isEmpty
                ? name
                : '${raw['shortCode']}',
            category: ProductCategory.fromCode('${raw['category'] ?? ''}'),
            density15KgM3: _num(
              raw['defaultDensity15'] ?? raw['density15KgM3'],
            ),
            colorHex: '${raw['colorHex'] ?? '#1565C0'}',
            isActive: raw['isActive'] != false,
            erpReportGroup: '${raw['erpReportGroup'] ?? 'Other'}',
            sortOrder: (raw['groupOrder'] as num?)?.toInt() ?? products.length,
          ),
        );
      }
    }

    final calibration = data['calibration'];
    Map<String, dynamic> section(String key) {
      if (calibration is Map && calibration[key] is Map) {
        return Map<String, dynamic>.from(calibration[key] as Map);
      }
      return const {};
    }

    final dipMap = section('dip');
    final fractionMap = section('fraction');

    List<CalibrationRow> rowsFromPairs(Object? pairs) {
      final rows = <CalibrationRow>[];
      if (pairs is List) {
        for (final p in pairs) {
          if (p is List && p.length >= 2) {
            final d = _num(p[0]);
            final v = _num(p[1]);
            if (d != null && v != null) {
              rows.add(CalibrationRow(dipMm: d, volumeLiters: v));
            }
          }
        }
      }
      rows.sort((a, b) => a.dipMm.compareTo(b.dipMm));
      return rows;
    }

    List<CalibrationRow> rowsFromEmbedded(Object? table, String tankName) {
      final rows = <CalibrationRow>[];
      if (table is List) {
        for (final r in table) {
          if (r is Map) {
            final d = _num(r['dipMm']);
            final volumes = r['volumes'];
            double? v;
            if (volumes is Map) {
              v = _num(volumes[tankName]);
              v ??= volumes.values
                  .map(_num)
                  .firstWhere((e) => e != null, orElse: () => null);
            }
            if (d != null && v != null) {
              rows.add(CalibrationRow(dipMm: d, volumeLiters: v));
            }
          }
        }
      }
      rows.sort((a, b) => a.dipMm.compareTo(b.dipMm));
      return rows;
    }

    /// Expands old 10mm-base + 0..9 fraction tables into direct 1mm rows:
    /// volume(base+frac) = baseVolume + fractionVolume[frac].
    List<CalibrationRow> expandFraction(
      List<CalibrationRow> base,
      Map<int, double> fraction,
    ) {
      final out = <CalibrationRow>[];
      for (var i = 0; i < base.length; i++) {
        final row = base[i];
        out.add(row);
        final isLast = i == base.length - 1;
        if (isLast) break;
        for (var f = 1; f <= 9; f++) {
          final fv = fraction[f];
          if (fv == null) continue;
          out.add(
            CalibrationRow(
              dipMm: row.dipMm + f,
              volumeLiters: row.volumeLiters + fv,
            ),
          );
        }
      }
      out.sort((a, b) => a.dipMm.compareTo(b.dipMm));
      // Dedupe keeping the larger volume (next base row wins ties).
      final deduped = <CalibrationRow>[];
      for (final r in out) {
        if (deduped.isNotEmpty && deduped.last.dipMm == r.dipMm) {
          if (r.volumeLiters > deduped.last.volumeLiters) {
            deduped[deduped.length - 1] = r;
          }
        } else {
          deduped.add(r);
        }
      }
      return deduped;
    }

    final tanks = <Tank>[];
    var totalRows = 0;
    var withoutCalib = 0;
    final rawTanks = data['tanks'];
    if (rawTanks is List) {
      for (final raw in rawTanks) {
        if (raw is! Map) continue;
        final name = '${raw['name'] ?? ''}'.trim();
        if (name.isEmpty) continue;
        var rows = rowsFromPairs(dipMap[name]);
        if (rows.isEmpty) rows = rowsFromEmbedded(raw['dipTable'], name);
        // Fraction expansion only for 10mm-base tables.
        final fracPairs = fractionMap[name];
        final mode = '${raw['dipCalibrationMode'] ?? 'AUTO'}';
        final hasNonTen = rows.any((r) => (r.dipMm % 10).abs() > 0.001);
        if (fracPairs is List &&
            fracPairs.isNotEmpty &&
            !hasNonTen &&
            mode != 'DIRECT_1MM') {
          final fraction = <int, double>{};
          for (final p in fracPairs) {
            if (p is List && p.length >= 2) {
              final mm = _num(p[0])?.toInt();
              final v = _num(p[1]);
              if (mm != null && v != null && mm >= 1 && mm <= 9) {
                fraction[mm] = v;
              }
            }
          }
          if (fraction.isNotEmpty) rows = expandFraction(rows, fraction);
        }
        // Validate; invalid tables are dropped with a warning, tank kept.
        if (rows.length >= 2) {
          try {
            CalibrationTable(rows);
          } on Exception catch (e) {
            warnings.add('Tank "$name": calibration dropped ($e)');
            rows = const [];
          }
        } else if (rows.isNotEmpty) {
          warnings.add(
            'Tank "$name": only ${rows.length} calibration row(s), dropped.',
          );
          rows = const [];
        }
        if (rows.isEmpty) withoutCalib++;
        totalRows += rows.length;
        tanks.add(
          Tank(
            id: '${raw['id'] ?? 'tank-$name'}',
            name: name,
            type: TankType.fromCode('${raw['type'] ?? ''}'),
            shape: TankShape.fromCode('${raw['shape'] ?? ''}'),
            productId:
                raw['productId']?.toString() ??
                raw['blendedProductId']?.toString(),
            maxVolumeLiters: _num(raw['maxVolumeLiters']),
            sortOrder: (raw['reportOrder'] as num?)?.toInt() ?? tanks.length,
            calibrationRows: rows,
          ),
        );
      }
    }
    // ---- Step 3 operations sections --------------------------------
    final tankIdByName = {
      for (final t in tanks) t.name.trim().toLowerCase(): t.id,
    };
    String tankIdFor(String name) =>
        tankIdByName[name.trim().toLowerCase()] ?? 'tank-$name';

    // Bulk dip sheets: our export section, or old app's
    // extraStorageKeys['bulk_dip_sheets_data'] JSON string (the old
    // backup had no dedicated field for them).
    final bulkDipSheets = <BulkDipSheet>[];
    void addBulkSheets(Object? rawList) {
      if (rawList is! List) return;
      for (final raw in rawList) {
        if (raw is! Map) continue;
        final dateStr = '${raw['dateStr'] ?? ''}';
        if (dateStr.length != 10) {
          warnings.add('Bulk dip sheet without a valid date skipped.');
          continue;
        }
        final entries = <BulkDipEntry>[];
        final rawEntries = raw['entries'];
        final entryMaps = <Map>[];
        if (rawEntries is Map) {
          entryMaps.addAll(rawEntries.values.whereType<Map>());
        } else if (rawEntries is List) {
          entryMaps.addAll(rawEntries.whereType<Map>());
        }
        for (final e in entryMaps) {
          final tankName = '${e['tankName'] ?? ''}'.trim();
          if (tankName.isEmpty) continue;
          final volume = _num(e['volumeLiters'] ?? e['calculatedVolume']);
          final net = _num(e['netVolumeLiters'] ?? e['netVolume']);
          entries.add(
            BulkDipEntry(
              tankId: '${e['tankId'] ?? tankIdFor(tankName)}',
              tankName: tankName,
              productName: e['productName']?.toString(),
              dipMm: _num(e['dipMm']),
              waterDipMm: _num(e['waterDipMm']),
              volumeLiters: volume,
              waterVolumeLiters: _num(
                e['waterVolumeLiters'] ?? e['waterVolume'],
              ),
              netVolumeLiters: net ?? volume,
              status:
                  e['status']?.toString() ??
                  (e['isInvalid'] == true
                      ? 'invalid'
                      : (volume == null ? 'missing_calibration' : 'ok')),
            ),
          );
        }
        bulkDipSheets.add(
          BulkDipSheet(
            id: '${raw['id'] ?? 'bulk-$dateStr-${bulkDipSheets.length}'}',
            dateStr: dateStr,
            title: '${raw['title'] ?? ''}',
            entries: entries,
          ),
        );
      }
    }

    addBulkSheets(data['bulkDipSheets']);
    final extraKeys = data['extraStorageKeys'];
    if (extraKeys is Map && extraKeys['bulk_dip_sheets_data'] is String) {
      try {
        addBulkSheets(jsonDecode(extraKeys['bulk_dip_sheets_data'] as String));
      } on FormatException {
        warnings.add('Old bulk dip sheets could not be parsed; skipped.');
      }
    }

    // Transfer logs: our section, plus old single-tank transactions
    // mapped as external receipt/delivery transfers.
    final transferLogs = <TransferLog>[];
    final rawTransfers = data['transferLogs'];
    if (rawTransfers is List) {
      for (final raw in rawTransfers.whereType<Map>()) {
        transferLogs.add(
          TransferLog(
            id: '${raw['id'] ?? 'transfer-${transferLogs.length}'}',
            dateTime:
                DateTime.tryParse('${raw['dateTime'] ?? ''}') ?? DateTime.now(),
            sourceTankId: '${raw['sourceTankId'] ?? ''}',
            sourceTankName: '${raw['sourceTankName'] ?? ''}',
            destTankId: '${raw['destTankId'] ?? ''}',
            destTankName: '${raw['destTankName'] ?? ''}',
            productName: raw['productName']?.toString(),
            mode: ReadingMode.fromCode(raw['mode']?.toString()),
            sourceBeforeDipMm: _num(raw['sourceBeforeDipMm']),
            sourceAfterDipMm: _num(raw['sourceAfterDipMm']),
            sourceBeforeVolumeLiters: _num(raw['sourceBeforeVolumeLiters']),
            sourceAfterVolumeLiters: _num(raw['sourceAfterVolumeLiters']),
            destBeforeDipMm: _num(raw['destBeforeDipMm']),
            destAfterDipMm: _num(raw['destAfterDipMm']),
            destBeforeVolumeLiters: _num(raw['destBeforeVolumeLiters']),
            destAfterVolumeLiters: _num(raw['destAfterVolumeLiters']),
            quantityOutLiters: _num(raw['quantityOutLiters']) ?? 0,
            quantityInLiters: _num(raw['quantityInLiters']) ?? 0,
            differenceLiters: _num(raw['differenceLiters']) ?? 0,
            remarks: '${raw['remarks'] ?? ''}',
          ),
        );
      }
    }
    final rawTransactions = data['transactions'];
    if (rawTransactions is List && rawTransactions.isNotEmpty) {
      var mapped = 0;
      for (final raw in rawTransactions.whereType<Map>()) {
        final tankName = '${raw['tankName'] ?? ''}'.trim();
        if (tankName.isEmpty) continue;
        final type = '${raw['type'] ?? ''}';
        final qty = (_num(raw['quantity']) ?? 0).abs();
        final isDelivery = type == 'DELIVERY';
        transferLogs.add(
          TransferLog(
            id: '${raw['id'] ?? 'tx-$mapped'}',
            dateTime:
                DateTime.tryParse(
                  '${raw['dateTime'] ?? ''}'.replaceFirst(' ', 'T'),
                ) ??
                DateTime.now(),
            sourceTankId: isDelivery ? tankIdFor(tankName) : 'external',
            sourceTankName: isDelivery ? tankName : 'External',
            destTankId: isDelivery ? 'external' : tankIdFor(tankName),
            destTankName: isDelivery ? 'External' : tankName,
            productName: raw['productName']?.toString(),
            mode: ReadingMode.volume,
            sourceBeforeVolumeLiters: isDelivery
                ? _num(raw['initialVolume'])
                : null,
            sourceAfterVolumeLiters: isDelivery
                ? _num(raw['finalVolume'])
                : null,
            destBeforeVolumeLiters: isDelivery
                ? null
                : _num(raw['initialVolume']),
            destAfterVolumeLiters: isDelivery ? null : _num(raw['finalVolume']),
            quantityOutLiters: qty,
            quantityInLiters: qty,
            remarks: 'Imported old $type transaction',
          ),
        );
        mapped++;
      }
      if (mapped > 0) {
        warnings.add(
          '$mapped old transaction(s) imported as external '
          'receipt/delivery transfer logs.',
        );
      }
    }

    // Blending: programs (old stages or our components); ratios are
    // derived from the latest matching old blend record when present.
    final blendPrograms = <BlendProgram>[];
    final recordsByProgram = <String, Map>{};
    final rawRecords = data['blendRecords'];
    if (rawRecords is List) {
      for (final raw in rawRecords.whereType<Map>()) {
        recordsByProgram['${raw['programId'] ?? ''}'] = raw;
      }
    }
    final rawPrograms = data['blendPrograms'];
    if (rawPrograms is List) {
      for (final raw in rawPrograms.whereType<Map>()) {
        final name = '${raw['name'] ?? ''}'.trim();
        if (name.isEmpty) continue;
        final programId = '${raw['id'] ?? 'blend-$name'}';
        final record = recordsByProgram.remove(programId);
        final transfers = <String, double>{};
        var finalVolume = _num(raw['targetVolumeLiters']);
        if (record != null) {
          finalVolume ??= _num(record['finalVolumeL']);
          final comps = record['componentTransfers'];
          if (comps is List) {
            for (final c in comps.whereType<Map>()) {
              transfers['${c['stageName'] ?? ''}'.trim().toLowerCase()] =
                  _num(c['transferredL']) ?? 0;
            }
          }
        }
        final components = <BlendComponent>[];
        final rawComponents = raw['components'];
        final rawStages = raw['stages'];
        if (rawComponents is List) {
          for (final c in rawComponents.whereType<Map>()) {
            components.add(
              BlendComponent(
                id: '${c['id'] ?? 'comp-${components.length}'}',
                name: '${c['name'] ?? ''}',
                sourceTankName: c['sourceTankName']?.toString(),
                productId: c['productId']?.toString(),
                ratioPercent: _num(c['ratioPercent']) ?? 0,
                density15KgM3: _num(c['density15KgM3']),
                quantityLiters: _num(c['quantityLiters']),
              ),
            );
          }
        } else if (rawStages is List) {
          for (final s in rawStages.whereType<Map>()) {
            final stageName = '${s['stageName'] ?? ''}';
            final qty = transfers[stageName.trim().toLowerCase()];
            components.add(
              BlendComponent(
                id: '${s['id'] ?? 'stage-${components.length}'}',
                name: '${s['componentName'] ?? ''}'.trim().isEmpty
                    ? stageName
                    : '${s['componentName']}',
                productId: s['productId']?.toString(),
                ratioPercent:
                    (qty != null && finalVolume != null && finalVolume > 0)
                    ? qty / finalVolume * 100
                    : 0,
                quantityLiters: qty,
              ),
            );
          }
          if (components.any((c) => c.ratioPercent == 0)) {
            warnings.add(
              'Blend program "$name": component ratios were not in the '
              'old backup; enter them before calculating.',
            );
          }
        }
        blendPrograms.add(
          BlendProgram(
            id: programId,
            name: name,
            tankId: raw['tankId']?.toString(),
            tankName: '${raw['tankName'] ?? ''}',
            targetVolumeLiters: finalVolume,
            targetDensity15KgM3: _num(raw['targetDensity15KgM3']),
            components: components,
          ),
        );
      }
    }
    if (recordsByProgram.isNotEmpty) {
      warnings.add(
        '${recordsByProgram.length} old blend record(s) had no matching '
        'program and were not imported as programs.',
      );
    }

    // Drafts import directly (same shape old and new).
    final drafts = <SavedDraft>[];
    final rawDrafts = data['drafts'];
    if (rawDrafts is List) {
      for (final raw in rawDrafts.whereType<Map>()) {
        final moduleKey = '${raw['moduleKey'] ?? ''}'.trim();
        if (moduleKey.isEmpty) continue;
        final modified = raw['lastModified'];
        drafts.add(
          SavedDraft(
            id: '${raw['id'] ?? 'draft-${drafts.length}'}',
            moduleKey: moduleKey,
            moduleTitle: '${raw['moduleTitle'] ?? moduleKey}',
            contextKey: '${raw['contextKey'] ?? ''}',
            payloadJson: '${raw['payloadJson'] ?? '{}'}',
            updatedAt: modified is num
                ? DateTime.fromMillisecondsSinceEpoch(modified.toInt())
                : DateTime.tryParse('${raw['updatedAt'] ?? ''}'),
          ),
        );
      }
    }

    // ---- Step 4 process/reporting sections --------------------------
    // Records keep their full original JSON as payloadJson so
    // re-export is lossless; typed fields are extracted for listing.
    String payloadOf(Map raw) => jsonEncode(raw);
    List<Map> mapsOf(String key) {
      final raw = data[key];
      return raw is List ? raw.whereType<Map>().toList() : const [];
    }

    final productionDays = <ProductionDay>[];
    for (final raw in mapsOf('productionReportDays')) {
      final dateStr = '${raw['dateStr'] ?? ''}';
      if (dateStr.length != 10) {
        warnings.add('Production day without a valid date skipped.');
        continue;
      }
      productionDays.add(
        ProductionDay(
          id: '${raw['id'] ?? 'prod-day-$dateStr'}',
          dateStr: dateStr,
          payloadJson: payloadOf(raw),
        ),
      );
    }
    final productionSetup = data['productionReportSetup'];
    final productionSetupJson = productionSetup is Map
        ? jsonEncode(productionSetup)
        : null;

    final lossReports = <LossReportRecord>[
      for (final raw in mapsOf('lossReports'))
        LossReportRecord(
          id: '${raw['id'] ?? 'loss-${raw['startTime'] ?? ''}'}',
          startTime: '${raw['startTime'] ?? ''}',
          endTime: '${raw['endTime'] ?? ''}',
          mode: '${raw['mode'] ?? 'NORMAL'}',
          totalFeedLiters: _num(raw['totalFeed']),
          totalProductLiters: _num(raw['totalProduct']),
          lossPercent: _num(raw['lossPercent']),
          flag: '${raw['flag'] ?? ''}',
          payloadJson: payloadOf(raw),
        ),
    ];

    final chemicals = <Chemical>[];
    for (final raw in mapsOf('chemicals')) {
      final name = '${raw['name'] ?? ''}'.trim();
      final density = _num(raw['densityKgL']);
      if (name.isEmpty || density == null || density <= 0) {
        warnings.add('Chemical "$name" skipped (missing name/density).');
        continue;
      }
      chemicals.add(
        Chemical(
          id: '${raw['id'] ?? 'chem-$name'}',
          name: name,
          densityKgL: density,
          activeFractionPercent: _num(raw['activeFractionPercent']) ?? 100,
          elementFactor: _num(raw['elementFactor']) ?? 1,
          basisStreamName: '${raw['dosingBasisStreamName'] ?? ''}',
          targetWtPpm: _num(raw['targetWtPpm']) ?? 0,
          minPpm: _num(raw['minPpm']) ?? 0,
          maxPpm: _num(raw['maxPpm']) ?? 0,
          payloadJson: payloadOf(raw),
        ),
      );
    }

    final dosingTanks = <DosingTank>[];
    for (final raw in mapsOf('dosingTanks')) {
      final name = '${raw['name'] ?? ''}'.trim();
      if (name.isEmpty) continue;
      dosingTanks.add(
        DosingTank(
          id: '${raw['id'] ?? 'dosing-$name'}',
          name: name,
          diameterMm: _num(raw['diameterMm']) ?? 0,
          heightMm: _num(raw['heightMm']) ?? 0,
          overrideLitresPerMm: _num(raw['overrideLitresPerMm']),
          linkedChemicalName: '${raw['linkedChemicalName'] ?? ''}',
          payloadJson: payloadOf(raw),
        ),
      );
    }

    final injectionRecords = <InjectionRecord>[
      for (final raw in mapsOf('injectionRecords'))
        InjectionRecord(
          id: '${raw['id'] ?? 'inj-${raw['date'] ?? ''}-${raw['chemicalName'] ?? ''}'}',
          dateStr: '${raw['date'] ?? ''}',
          chemicalName: '${raw['chemicalName'] ?? ''}',
          tankName: '${raw['tankName'] ?? ''}',
          dosingLitersPerHour: _num(raw['dosingLHr']),
          dosingMmPerDay: _num(raw['dosingMmDay']),
          basisStreamKgHr: _num(raw['basisStreamKgHr']),
          wtPpm: _num(raw['wtPpm']),
          status: '${raw['status'] ?? ''}',
          payloadJson: payloadOf(raw),
        ),
    ];

    final solutionPresets = <SolutionPreset>[];
    for (final raw in mapsOf('solutionPresets')) {
      final name = '${raw['name'] ?? ''}'.trim();
      if (name.isEmpty) continue;
      solutionPresets.add(
        SolutionPreset(
          id: '${raw['id'] ?? 'preset-$name'}',
          name: name,
          neatChemicalName: '${raw['neatChemicalName'] ?? ''}',
          neatDensityKgL: _num(raw['neatDensityKgL']) ?? 1,
          solventName: '${raw['solventName'] ?? ''}',
          strengthPercent: _num(raw['strengthPercent']) ?? 0,
          basis:
              '${raw['basisString'] ?? raw['basis'] ?? 'VOLUME'}'
                  .toUpperCase()
                  .contains('WEIGHT')
              ? 'WEIGHT'
              : 'VOLUME',
          defaultTankName: '${raw['defaultTankName'] ?? ''}',
          drumSizeKg: _num(raw['drumSizeKg']) ?? 200,
          payloadJson: payloadOf(raw),
        ),
      );
    }

    final solutionBatches = <SolutionBatch>[
      for (final raw in mapsOf('solutionBatches'))
        SolutionBatch(
          id: '${raw['id'] ?? 'batch-${raw['dateTime'] ?? ''}'}',
          dateTime: '${raw['dateTime'] ?? ''}',
          presetName: '${raw['presetName'] ?? ''}',
          plannedStrengthPercent: _num(raw['plannedStrengthPercent']),
          actualStrengthPercent: _num(raw['actualStrengthPercent']),
          neatVolumeLiters: _num(raw['neatVolumeL']),
          solventVolumeLiters: _num(raw['solventVolumeL']),
          totalVolumeLiters: _num(raw['totalVolumeL']),
          tankName: '${raw['tankName'] ?? ''}',
          payloadJson: payloadOf(raw),
        ),
    ];

    final cruTables = data['cruLookupTables'];
    final cruTablesJson = cruTables is Map ? jsonEncode(cruTables) : null;
    final cruRecords = <CruRecord>[
      for (final raw in mapsOf('cruActivityRecords'))
        CruRecord(
          id: '${raw['id'] ?? 'cru-${raw['dateTime'] ?? ''}'}',
          dateTime: '${raw['dateTime'] ?? ''}',
          ronClear: _num(raw['ronClear']),
          actualWait: _num(raw['actualWait']),
          correctedSorWait: _num(raw['correctedSorWait']),
          activityLoss: _num(raw['activityLoss']),
          payloadJson: payloadOf(raw),
        ),
    ];
    final cruBeds = <CruBed>[];
    var bedIndex = 0;
    for (final raw in mapsOf('cruReactorBeds')) {
      final name = '${raw['name'] ?? ''}'.trim();
      cruBeds.add(
        CruBed(
          id: '${raw['id'] ?? 'bed-$bedIndex'}',
          name: name.isEmpty ? 'Bed ${bedIndex + 1}' : name,
          catalystWeightTonnes: _num(raw['catalystWeightTonnes']) ?? 0,
          inletTempC: _num(raw['inletTempC']) ?? 490,
          outletTempC: _num(raw['outletTempC']) ?? 430,
          sortOrder: bedIndex,
          payloadJson: payloadOf(raw),
        ),
      );
      bedIndex++;
    }

    final readingLogs = <ReadingLog>[
      for (final raw in mapsOf('readingLogs'))
        ReadingLog(
          id: '${raw['id'] ?? 'reading-${raw['dateTime'] ?? ''}-${raw['tankName'] ?? ''}'}',
          tankName: '${raw['tankName'] ?? ''}',
          dateTime: '${raw['dateTime'] ?? raw['timestamp'] ?? ''}',
          payloadJson: payloadOf(raw),
        ),
    ];

    // N2 calibration rows from calibration.n2 (tankName -> pairs).
    final n2RowsByTank = <String, List<List<double>>>{};
    section('n2').forEach((tankName, pairs) {
      final rows = <List<double>>[];
      if (pairs is List) {
        for (final pair in pairs) {
          if (pair is List && pair.length >= 2) {
            final h = _num(pair[0]);
            final v = _num(pair[1]);
            if (h != null && v != null) rows.add([h, v]);
          }
        }
      }
      if (rows.isNotEmpty) {
        rows.sort((a, b) => a[0].compareTo(b[0]));
        n2RowsByTank[tankName] = rows;
      }
    });

    final n2Readings = <N2Reading>[
      for (final raw in mapsOf('n2Readings'))
        if (_num(raw['heightMm']) != null && _num(raw['volume']) != null)
          N2Reading(
            id: '${raw['id'] ?? 'n2-${raw['dateTime'] ?? ''}-${raw['tankName'] ?? ''}'}',
            tankName: '${raw['tankName'] ?? ''}',
            heightMm: _num(raw['heightMm'])!,
            volume: _num(raw['volume'])!,
            dateTime: '${raw['dateTime'] ?? ''}',
            payloadJson: payloadOf(raw),
          ),
    ];

    final process = ProcessData(
      productionDays: productionDays,
      productionSetupJson: productionSetupJson,
      lossReports: lossReports,
      injectionRecords: injectionRecords,
      solutionPresets: solutionPresets,
      solutionBatches: solutionBatches,
      dosingTanks: dosingTanks,
      chemicals: chemicals,
      cruTablesJson: cruTablesJson,
      cruRecords: cruRecords,
      cruBeds: cruBeds,
      readingLogs: readingLogs,
      n2RowsByTank: n2RowsByTank,
      n2Readings: n2Readings,
    );

    // Still not imported: edit logs (audit trail of the old app).
    final editLogs = data['editLogs'];
    if (editLogs is List && editLogs.isNotEmpty) {
      warnings.add(
        '${editLogs.length} old edit log(s) in backup not imported.',
      );
    }
    if (data['settings'] != null) {
      warnings.add('Backup settings/PIN are never imported.');
    }

    if (tanks.isEmpty &&
        products.isEmpty &&
        bulkDipSheets.isEmpty &&
        transferLogs.isEmpty &&
        blendPrograms.isEmpty &&
        drafts.isEmpty &&
        process.isEmpty) {
      throw const BackupException(
        'empty_backup',
        'Backup contains no tanks, products or operations data.',
      );
    }
    return BackupPreview(
      schemaVersion: schema,
      createdAt: createdAt,
      tanks: tanks,
      products: products,
      calibrationRows: totalRows,
      tanksWithoutCalibration: withoutCalib,
      warnings: warnings,
      bulkDipSheets: bulkDipSheets,
      transferLogs: transferLogs,
      blendPrograms: blendPrograms,
      drafts: drafts,
      process: process,
    );
  }

  /// Stored payload merged over typed fallbacks (payload wins, so
  /// imported old records re-export losslessly).
  static Map<String, dynamic> _payloadMap(
    String payloadJson,
    Map<String, dynamic> fallback,
  ) {
    try {
      final decoded = jsonDecode(payloadJson);
      if (decoded is Map<String, dynamic> && decoded.isNotEmpty) {
        return {...fallback, ...decoded};
      }
    } on FormatException {
      // fall through to typed fields
    }
    return fallback;
  }

  /// Builds a new-format backup (schema 3, same envelope shape so the
  /// same importer reads it). No settings/PIN material is exported.
  static String buildExport({
    required List<Tank> tanks,
    required List<Product> products,
    List<BulkDipSheet> bulkDipSheets = const [],
    List<TransferLog> transferLogs = const [],
    List<BlendProgram> blendPrograms = const [],
    List<SavedDraft> drafts = const [],
    ProcessData process = const ProcessData(),
    DateTime? now,
  }) {
    final payload = <String, dynamic>{
      'tanks': [
        for (final t in tanks)
          {
            'id': t.id,
            'name': t.name,
            'type': t.type.code,
            'shape': t.shape.code,
            'maxVolumeLiters': t.maxVolumeLiters,
            'productId': t.productId,
            'reportOrder': t.sortOrder,
            'dipCalibrationMode': 'DIRECT_1MM',
          },
      ],
      'calibration': {
        'dip': {
          for (final t in tanks)
            if (t.calibrationRows.isNotEmpty)
              t.name: [
                for (final r in t.calibrationRows) [r.dipMm, r.volumeLiters],
              ],
        },
        'fraction': <String, dynamic>{},
        'n2': process.n2RowsByTank,
      },
      'products': [
        for (final p in products)
          {
            'id': p.id,
            'name': p.name,
            'shortCode': p.shortCode,
            'category': p.category.code,
            'defaultDensity15': p.density15KgM3,
            'colorHex': p.colorHex,
            'isActive': p.isActive,
            'erpReportGroup': p.erpReportGroup,
            'groupOrder': p.sortOrder,
          },
      ],
      'bulkDipSheets': [
        for (final s in bulkDipSheets)
          {
            'id': s.id,
            'dateStr': s.dateStr,
            'title': s.title,
            'entries': [
              for (final e in s.entries)
                {
                  'tankId': e.tankId,
                  'tankName': e.tankName,
                  'productName': e.productName,
                  'dipMm': e.dipMm,
                  'waterDipMm': e.waterDipMm,
                  'volumeLiters': e.volumeLiters,
                  'waterVolumeLiters': e.waterVolumeLiters,
                  'netVolumeLiters': e.netVolumeLiters,
                  'status': e.status,
                },
            ],
          },
      ],
      'transferLogs': [
        for (final l in transferLogs)
          {
            'id': l.id,
            'dateTime': l.dateTime.toIso8601String(),
            'sourceTankId': l.sourceTankId,
            'sourceTankName': l.sourceTankName,
            'destTankId': l.destTankId,
            'destTankName': l.destTankName,
            'productName': l.productName,
            'mode': l.mode.code,
            'sourceBeforeDipMm': l.sourceBeforeDipMm,
            'sourceAfterDipMm': l.sourceAfterDipMm,
            'sourceBeforeVolumeLiters': l.sourceBeforeVolumeLiters,
            'sourceAfterVolumeLiters': l.sourceAfterVolumeLiters,
            'destBeforeDipMm': l.destBeforeDipMm,
            'destAfterDipMm': l.destAfterDipMm,
            'destBeforeVolumeLiters': l.destBeforeVolumeLiters,
            'destAfterVolumeLiters': l.destAfterVolumeLiters,
            'quantityOutLiters': l.quantityOutLiters,
            'quantityInLiters': l.quantityInLiters,
            'differenceLiters': l.differenceLiters,
            'remarks': l.remarks,
          },
      ],
      'blendPrograms': [
        for (final p in blendPrograms)
          {
            'id': p.id,
            'name': p.name,
            'tankId': p.tankId,
            'tankName': p.tankName,
            'targetVolumeLiters': p.targetVolumeLiters,
            'targetDensity15KgM3': p.targetDensity15KgM3,
            'components': [
              for (final c in p.components)
                {
                  'id': c.id,
                  'name': c.name,
                  'sourceTankName': c.sourceTankName,
                  'productId': c.productId,
                  'ratioPercent': c.ratioPercent,
                  'density15KgM3': c.density15KgM3,
                  'quantityLiters': c.quantityLiters,
                },
            ],
          },
      ],
      'drafts': [
        for (final d in drafts)
          {
            'id': d.id,
            'moduleKey': d.moduleKey,
            'moduleTitle': d.moduleTitle,
            'contextKey': d.contextKey,
            'payloadJson': d.payloadJson,
            'lastModified': d.updatedAt?.millisecondsSinceEpoch,
          },
      ],
      // Step 4 sections, same keys as the old backup. Records export
      // their stored payload (lossless); typed fields fill any gaps.
      'productionReportDays': [
        for (final d in process.productionDays)
          _payloadMap(d.payloadJson, {'id': d.id, 'dateStr': d.dateStr}),
      ],
      'productionReportSetup': process.productionSetupJson == null
          ? null
          : jsonDecode(process.productionSetupJson!),
      'lossReports': [
        for (final r in process.lossReports)
          _payloadMap(r.payloadJson, {
            'id': r.id,
            'startTime': r.startTime,
            'endTime': r.endTime,
            'mode': r.mode,
            'totalFeed': r.totalFeedLiters,
            'totalProduct': r.totalProductLiters,
            'lossPercent': r.lossPercent,
            'flag': r.flag,
          }),
      ],
      'injectionRecords': [
        for (final r in process.injectionRecords)
          _payloadMap(r.payloadJson, {
            'id': r.id,
            'date': r.dateStr,
            'chemicalName': r.chemicalName,
            'tankName': r.tankName,
            'dosingLHr': r.dosingLitersPerHour,
            'dosingMmDay': r.dosingMmPerDay,
            'basisStreamKgHr': r.basisStreamKgHr,
            'wtPpm': r.wtPpm,
            'status': r.status,
          }),
      ],
      'solutionPresets': [
        for (final p in process.solutionPresets)
          _payloadMap(p.payloadJson, {
            'id': p.id,
            'name': p.name,
            'neatChemicalName': p.neatChemicalName,
            'neatDensityKgL': p.neatDensityKgL,
            'solventName': p.solventName,
            'strengthPercent': p.strengthPercent,
            'basisString': p.basis,
            'defaultTankName': p.defaultTankName,
            'drumSizeKg': p.drumSizeKg,
          }),
      ],
      'solutionBatches': [
        for (final b in process.solutionBatches)
          _payloadMap(b.payloadJson, {
            'id': b.id,
            'dateTime': b.dateTime,
            'presetName': b.presetName,
            'plannedStrengthPercent': b.plannedStrengthPercent,
            'actualStrengthPercent': b.actualStrengthPercent,
            'neatVolumeL': b.neatVolumeLiters,
            'solventVolumeL': b.solventVolumeLiters,
            'totalVolumeL': b.totalVolumeLiters,
            'tankName': b.tankName,
          }),
      ],
      'dosingTanks': [
        for (final t in process.dosingTanks)
          _payloadMap(t.payloadJson, {
            'id': t.id,
            'name': t.name,
            'diameterMm': t.diameterMm,
            'heightMm': t.heightMm,
            'overrideLitresPerMm': t.overrideLitresPerMm,
            'linkedChemicalName': t.linkedChemicalName,
          }),
      ],
      'chemicals': [
        for (final c in process.chemicals)
          _payloadMap(c.payloadJson, {
            'id': c.id,
            'name': c.name,
            'densityKgL': c.densityKgL,
            'activeFractionPercent': c.activeFractionPercent,
            'elementFactor': c.elementFactor,
            'dosingBasisStreamName': c.basisStreamName,
            'targetWtPpm': c.targetWtPpm,
            'minPpm': c.minPpm,
            'maxPpm': c.maxPpm,
          }),
      ],
      'cruLookupTables': process.cruTablesJson == null
          ? null
          : jsonDecode(process.cruTablesJson!),
      'cruActivityRecords': [
        for (final r in process.cruRecords)
          _payloadMap(r.payloadJson, {
            'id': r.id,
            'dateTime': r.dateTime,
            'ronClear': r.ronClear,
            'actualWait': r.actualWait,
            'correctedSorWait': r.correctedSorWait,
            'activityLoss': r.activityLoss,
          }),
      ],
      'cruReactorBeds': [
        for (final b in process.cruBeds)
          _payloadMap(b.payloadJson, {
            'id': b.id,
            'name': b.name,
            'catalystWeightTonnes': b.catalystWeightTonnes,
            'inletTempC': b.inletTempC,
            'outletTempC': b.outletTempC,
          }),
      ],
      'readingLogs': [
        for (final r in process.readingLogs)
          _payloadMap(r.payloadJson, {
            'id': r.id,
            'tankName': r.tankName,
            'dateTime': r.dateTime,
          }),
      ],
      'n2Readings': [
        for (final r in process.n2Readings)
          _payloadMap(r.payloadJson, {
            'id': r.id,
            'tankName': r.tankName,
            'heightMm': r.heightMm,
            'volume': r.volume,
            'dateTime': r.dateTime,
          }),
      ],
    };
    final payloadJson = jsonEncode(payload);
    final envelope = <String, dynamic>{
      'app': 'TankCalc',
      'schemaVersion': currentSchema,
      'createdAt': (now ?? DateTime.now()).toIso8601String(),
      'deviceInfo': 'Tank Calc Flutter',
      'manifest': {
        'exportType': 'FULL_BACKUP',
        'tanksCount': tanks.length,
        'productsCount': products.length,
        'totalDipRows': tanks.fold<int>(
          0,
          (s, t) => s + t.calibrationRows.length,
        ),
        'bulkDipSheetsCount': bulkDipSheets.length,
        'transferLogsCount': transferLogs.length,
        'blendProgramsCount': blendPrograms.length,
        'draftsCount': drafts.length,
        'productionDaysCount': process.productionDays.length,
        'lossReportsCount': process.lossReports.length,
        'injectionRecordsCount': process.injectionRecords.length,
        'solutionPresetsCount': process.solutionPresets.length,
        'solutionBatchesCount': process.solutionBatches.length,
        'dosingTanksCount': process.dosingTanks.length,
        'chemicalsCount': process.chemicals.length,
        'cruActivityRecordsCount': process.cruRecords.length,
        'cruReactorBedsCount': process.cruBeds.length,
        'readingLogsCount': process.readingLogs.length,
      },
      'checksum': sha256Hex(payloadJson),
      // Embedded via raw splice below so checksum span matches exactly.
      'data': null,
    };
    final envelopeJson = jsonEncode(envelope);
    return envelopeJson.replaceFirst('"data":null', '"data":$payloadJson');
  }
}
