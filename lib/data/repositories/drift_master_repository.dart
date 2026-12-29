import 'package:drift/drift.dart';

import '../../domain/engines/calibration_engine.dart';
import '../../domain/entities/operations.dart';
import '../../domain/entities/process.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/tank.dart';
import '../db/app_database.dart';
import 'operations_repository.dart';
import 'process_repository.dart';
import 'tank_repository.dart';

class DriftMasterRepository
    implements MasterDataRepository, OperationsRepository, ProcessRepository {
  DriftMasterRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Tank>> watchTanks() async* {
    await for (final _ in _db.select(_db.tanks).watch()) {
      yield await listTanks();
    }
  }

  @override
  Stream<List<Product>> watchProducts() {
    final q = _db.select(_db.products)
      ..orderBy([
        (p) => OrderingTerm.asc(p.sortOrder),
        (p) => OrderingTerm.asc(p.name),
      ]);
    return q.watch().map((rows) => rows.map(_productFromRow).toList());
  }

  @override
  Future<List<Tank>> listTanks() async {
    final tankRows =
        await (_db.select(_db.tanks)..orderBy([
              (t) => OrderingTerm.asc(t.sortOrder),
              (t) => OrderingTerm.asc(t.name),
            ]))
            .get();
    final calibRows = await (_db.select(
      _db.calibrationRows,
    )..orderBy([(r) => OrderingTerm.asc(r.dipMm)])).get();
    final byTank = <String, List<CalibrationRow>>{};
    for (final r in calibRows) {
      byTank
          .putIfAbsent(r.tankId, () => [])
          .add(CalibrationRow(dipMm: r.dipMm, volumeLiters: r.volumeLiters));
    }
    return [
      for (final t in tankRows)
        Tank(
          id: t.id,
          name: t.name,
          type: TankType.fromCode(t.type),
          shape: TankShape.fromCode(t.shape),
          productId: t.productId,
          maxVolumeLiters: t.maxVolumeLiters,
          isDemo: t.isDemo,
          sortOrder: t.sortOrder,
          calibrationRows: byTank[t.id] ?? const [],
        ),
    ];
  }

  @override
  Future<List<Product>> listProducts() async {
    final rows =
        await (_db.select(_db.products)..orderBy([
              (p) => OrderingTerm.asc(p.sortOrder),
              (p) => OrderingTerm.asc(p.name),
            ]))
            .get();
    return rows.map(_productFromRow).toList();
  }

  Product _productFromRow(ProductRow r) => Product(
    id: r.id,
    name: r.name,
    shortCode: r.shortCode,
    category: ProductCategory.fromCode(r.category),
    density15KgM3: r.density15KgM3,
    colorHex: r.colorHex,
    isActive: r.isActive,
    isDemo: r.isDemo,
    erpReportGroup: r.erpReportGroup,
    sortOrder: r.sortOrder,
  );

  TanksCompanion _tankCompanion(Tank t) => TanksCompanion.insert(
    id: t.id,
    name: t.name,
    type: Value(t.type.code),
    shape: Value(t.shape.code),
    productId: Value(t.productId),
    maxVolumeLiters: Value(t.maxVolumeLiters),
    isDemo: Value(t.isDemo),
    sortOrder: Value(t.sortOrder),
    updatedAt: Value(DateTime.now()),
  );

  ProductsCompanion _productCompanion(Product p) => ProductsCompanion.insert(
    id: p.id,
    name: p.name,
    shortCode: p.shortCode,
    category: Value(p.category.code),
    density15KgM3: Value(p.density15KgM3),
    colorHex: Value(p.colorHex),
    isActive: Value(p.isActive),
    isDemo: Value(p.isDemo),
    erpReportGroup: Value(p.erpReportGroup),
    sortOrder: Value(p.sortOrder),
    updatedAt: Value(DateTime.now()),
  );

  Future<void> _writeCalibration(Tank tank) async {
    await (_db.delete(
      _db.calibrationRows,
    )..where((r) => r.tankId.equals(tank.id))).go();
    if (tank.calibrationRows.isNotEmpty) {
      await _db.batch((b) {
        b.insertAll(_db.calibrationRows, [
          for (final r in tank.calibrationRows)
            CalibrationRowsCompanion.insert(
              tankId: tank.id,
              dipMm: r.dipMm,
              volumeLiters: r.volumeLiters,
            ),
        ]);
      });
    }
  }

  @override
  Future<void> saveTank(Tank tank) => _db.transaction(() async {
    await _db.into(_db.tanks).insertOnConflictUpdate(_tankCompanion(tank));
    await _writeCalibration(tank);
  });

  @override
  Future<void> deleteTank(String id) =>
      (_db.delete(_db.tanks)..where((t) => t.id.equals(id))).go();

  @override
  Future<void> saveProduct(Product product) =>
      _db.into(_db.products).insertOnConflictUpdate(_productCompanion(product));

  @override
  Future<void> deleteProduct(String id) =>
      (_db.delete(_db.products)..where((p) => p.id.equals(id))).go();

  @override
  Future<void> replaceMasterData({
    required List<Tank> tanks,
    required List<Product> products,
  }) => _db.transaction(() => _replaceMasterData(tanks, products));

  Future<void> _replaceMasterData(
    List<Tank> tanks,
    List<Product> products,
  ) async {
    await _db.delete(_db.calibrationRows).go();
    await _db.delete(_db.tanks).go();
    await _db.delete(_db.products).go();
    for (final p in products) {
      await _db.into(_db.products).insert(_productCompanion(p));
    }
    final productIds = products.map((p) => p.id).toSet();
    for (final t in tanks) {
      final safe = (t.productId != null && !productIds.contains(t.productId))
          ? t.copyWith(clearProduct: true)
          : t;
      await _db.into(_db.tanks).insert(_tankCompanion(safe));
      await _writeCalibration(safe);
    }
  }

  @override
  Future<String?> getSetting(String key) async {
    final row = await (_db.select(
      _db.settings,
    )..where((s) => s.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  @override
  Future<void> setSetting(String key, String value) => _db
      .into(_db.settings)
      .insertOnConflictUpdate(SettingsCompanion.insert(key: key, value: value));

  @override
  Future<void> deleteSetting(String key) =>
      (_db.delete(_db.settings)..where((s) => s.key.equals(key))).go();

  @override
  Future<void> seedDemoDataIfEmpty() async {
    if (await getSetting('seeded_v1') != null) return;
    final existing = await listTanks();
    if (existing.isEmpty) {
      const ms = Product(
        id: 'demo-ms',
        name: 'MS (demo)',
        shortCode: 'MS',
        density15KgM3: 745,
        colorHex: '#EF6C00',
        isDemo: true,
        sortOrder: 1,
      );
      const hsd = Product(
        id: 'demo-hsd',
        name: 'HSD (demo)',
        shortCode: 'HSD',
        density15KgM3: 830,
        colorHex: '#37474F',
        isDemo: true,
        sortOrder: 2,
      );
      await saveProduct(ms);
      await saveProduct(hsd);
      await saveTank(
        Tank(
          id: 'demo-t101',
          name: 'T-101 (demo)',
          productId: ms.id,
          isDemo: true,
          sortOrder: 1,
          calibrationRows: const [
            CalibrationRow(dipMm: 0, volumeLiters: 0),
            CalibrationRow(dipMm: 1000, volumeLiters: 102400),
            CalibrationRow(dipMm: 2000, volumeLiters: 204900),
            CalibrationRow(dipMm: 3000, volumeLiters: 307500),
            CalibrationRow(dipMm: 4000, volumeLiters: 410200),
            CalibrationRow(dipMm: 5000, volumeLiters: 513000),
            CalibrationRow(dipMm: 6000, volumeLiters: 615900),
            CalibrationRow(dipMm: 7000, volumeLiters: 718900),
            CalibrationRow(dipMm: 8000, volumeLiters: 822000),
            CalibrationRow(dipMm: 9000, volumeLiters: 925200),
            CalibrationRow(dipMm: 10000, volumeLiters: 1028500),
          ],
        ),
      );
      await saveTank(
        const Tank(
          id: 'demo-t102',
          name: 'T-102 (demo, no calibration)',
          productId: 'demo-hsd',
          isDemo: true,
          sortOrder: 2,
        ),
      );
    }
    await setSetting('seeded_v1', '1');
  }

  // ---- Step 3 operations -------------------------------------------

  @override
  Stream<List<BulkDipSheet>> watchBulkDipSheets() async* {
    await for (final _ in _db.select(_db.bulkDipSheets).watch()) {
      yield await listBulkDipSheets();
    }
  }

  @override
  Future<List<BulkDipSheet>> listBulkDipSheets() async {
    final sheets =
        await (_db.select(_db.bulkDipSheets)..orderBy([
              (s) => OrderingTerm.desc(s.dateStr),
              (s) => OrderingTerm.desc(s.updatedAt),
            ]))
            .get();
    final entryRows =
        await (_db.select(_db.bulkDipEntries)..orderBy([
              (e) => OrderingTerm.asc(e.sortOrder),
              (e) => OrderingTerm.asc(e.tankName),
            ]))
            .get();
    final bySheet = <String, List<BulkDipEntry>>{};
    for (final r in entryRows) {
      bySheet
          .putIfAbsent(r.sheetId, () => [])
          .add(
            BulkDipEntry(
              tankId: r.tankId,
              tankName: r.tankName,
              productName: r.productName,
              dipMm: r.dipMm,
              waterDipMm: r.waterDipMm,
              volumeLiters: r.volumeLiters,
              waterVolumeLiters: r.waterVolumeLiters,
              netVolumeLiters: r.netVolumeLiters,
              status: r.status,
            ),
          );
    }
    return [
      for (final s in sheets)
        BulkDipSheet(
          id: s.id,
          dateStr: s.dateStr,
          title: s.title,
          entries: bySheet[s.id] ?? const [],
          updatedAt: s.updatedAt,
        ),
    ];
  }

  Future<void> _writeBulkDipSheet(BulkDipSheet sheet) async {
    await _db
        .into(_db.bulkDipSheets)
        .insertOnConflictUpdate(
          BulkDipSheetsCompanion.insert(
            id: sheet.id,
            dateStr: sheet.dateStr,
            title: Value(sheet.title),
            updatedAt: Value(DateTime.now()),
          ),
        );
    await (_db.delete(
      _db.bulkDipEntries,
    )..where((e) => e.sheetId.equals(sheet.id))).go();
    if (sheet.entries.isNotEmpty) {
      await _db.batch((b) {
        b.insertAll(_db.bulkDipEntries, [
          for (var i = 0; i < sheet.entries.length; i++)
            BulkDipEntriesCompanion.insert(
              sheetId: sheet.id,
              tankId: sheet.entries[i].tankId,
              tankName: sheet.entries[i].tankName,
              productName: Value(sheet.entries[i].productName),
              dipMm: Value(sheet.entries[i].dipMm),
              waterDipMm: Value(sheet.entries[i].waterDipMm),
              volumeLiters: Value(sheet.entries[i].volumeLiters),
              waterVolumeLiters: Value(sheet.entries[i].waterVolumeLiters),
              netVolumeLiters: Value(sheet.entries[i].netVolumeLiters),
              status: Value(sheet.entries[i].status),
              sortOrder: Value(i),
            ),
        ]);
      });
    }
  }

  @override
  Future<void> saveBulkDipSheet(BulkDipSheet sheet) =>
      _db.transaction(() => _writeBulkDipSheet(sheet));

  @override
  Future<void> deleteBulkDipSheet(String id) =>
      (_db.delete(_db.bulkDipSheets)..where((s) => s.id.equals(id))).go();

  TransferLog _transferFromRow(TransferLogRow r) => TransferLog(
    id: r.id,
    dateTime: r.occurredAt,
    sourceTankId: r.sourceTankId,
    sourceTankName: r.sourceTankName,
    destTankId: r.destTankId,
    destTankName: r.destTankName,
    productName: r.productName,
    mode: ReadingMode.fromCode(r.mode),
    sourceBeforeDipMm: r.sourceBeforeDipMm,
    sourceAfterDipMm: r.sourceAfterDipMm,
    sourceBeforeVolumeLiters: r.sourceBeforeVolumeLiters,
    sourceAfterVolumeLiters: r.sourceAfterVolumeLiters,
    destBeforeDipMm: r.destBeforeDipMm,
    destAfterDipMm: r.destAfterDipMm,
    destBeforeVolumeLiters: r.destBeforeVolumeLiters,
    destAfterVolumeLiters: r.destAfterVolumeLiters,
    quantityOutLiters: r.quantityOutLiters,
    quantityInLiters: r.quantityInLiters,
    differenceLiters: r.differenceLiters,
    remarks: r.remarks,
  );

  TransferLogsCompanion _transferCompanion(TransferLog l) =>
      TransferLogsCompanion.insert(
        id: l.id,
        occurredAt: l.dateTime,
        sourceTankId: l.sourceTankId,
        sourceTankName: l.sourceTankName,
        destTankId: l.destTankId,
        destTankName: l.destTankName,
        productName: Value(l.productName),
        mode: Value(l.mode.code),
        sourceBeforeDipMm: Value(l.sourceBeforeDipMm),
        sourceAfterDipMm: Value(l.sourceAfterDipMm),
        sourceBeforeVolumeLiters: Value(l.sourceBeforeVolumeLiters),
        sourceAfterVolumeLiters: Value(l.sourceAfterVolumeLiters),
        destBeforeDipMm: Value(l.destBeforeDipMm),
        destAfterDipMm: Value(l.destAfterDipMm),
        destBeforeVolumeLiters: Value(l.destBeforeVolumeLiters),
        destAfterVolumeLiters: Value(l.destAfterVolumeLiters),
        quantityOutLiters: Value(l.quantityOutLiters),
        quantityInLiters: Value(l.quantityInLiters),
        differenceLiters: Value(l.differenceLiters),
        remarks: Value(l.remarks),
      );

  @override
  Stream<List<TransferLog>> watchTransferLogs() {
    final q = _db.select(_db.transferLogs)
      ..orderBy([(l) => OrderingTerm.desc(l.occurredAt)]);
    return q.watch().map((rows) => rows.map(_transferFromRow).toList());
  }

  @override
  Future<List<TransferLog>> listTransferLogs() async {
    final rows = await (_db.select(
      _db.transferLogs,
    )..orderBy([(l) => OrderingTerm.desc(l.occurredAt)])).get();
    return rows.map(_transferFromRow).toList();
  }

  @override
  Future<void> saveTransferLog(TransferLog log) => _db
      .into(_db.transferLogs)
      .insertOnConflictUpdate(_transferCompanion(log));

  @override
  Future<void> deleteTransferLog(String id) =>
      (_db.delete(_db.transferLogs)..where((l) => l.id.equals(id))).go();

  @override
  Stream<List<BlendProgram>> watchBlendPrograms() async* {
    await for (final _ in _db.select(_db.blendPrograms).watch()) {
      yield await listBlendPrograms();
    }
  }

  @override
  Future<List<BlendProgram>> listBlendPrograms() async {
    final programs = await (_db.select(
      _db.blendPrograms,
    )..orderBy([(p) => OrderingTerm.asc(p.name)])).get();
    final componentRows =
        await (_db.select(_db.blendComponents)..orderBy([
              (c) => OrderingTerm.asc(c.sortOrder),
              (c) => OrderingTerm.asc(c.name),
            ]))
            .get();
    final byProgram = <String, List<BlendComponent>>{};
    for (final r in componentRows) {
      byProgram
          .putIfAbsent(r.programId, () => [])
          .add(
            BlendComponent(
              id: r.componentKey,
              name: r.name,
              sourceTankName: r.sourceTankName,
              productId: r.productId,
              ratioPercent: r.ratioPercent,
              density15KgM3: r.density15KgM3,
              quantityLiters: r.quantityLiters,
            ),
          );
    }
    return [
      for (final p in programs)
        BlendProgram(
          id: p.id,
          name: p.name,
          tankId: p.tankId,
          tankName: p.tankName,
          targetVolumeLiters: p.targetVolumeLiters,
          targetDensity15KgM3: p.targetDensity15KgM3,
          components: byProgram[p.id] ?? const [],
          updatedAt: p.updatedAt,
        ),
    ];
  }

  Future<void> _writeBlendProgram(BlendProgram program) async {
    await _db
        .into(_db.blendPrograms)
        .insertOnConflictUpdate(
          BlendProgramsCompanion.insert(
            id: program.id,
            name: program.name,
            tankId: Value(program.tankId),
            tankName: Value(program.tankName),
            targetVolumeLiters: Value(program.targetVolumeLiters),
            targetDensity15KgM3: Value(program.targetDensity15KgM3),
            updatedAt: Value(DateTime.now()),
          ),
        );
    await (_db.delete(
      _db.blendComponents,
    )..where((c) => c.programId.equals(program.id))).go();
    if (program.components.isNotEmpty) {
      await _db.batch((b) {
        b.insertAll(_db.blendComponents, [
          for (var i = 0; i < program.components.length; i++)
            BlendComponentsCompanion.insert(
              programId: program.id,
              componentKey: program.components[i].id,
              name: program.components[i].name,
              sourceTankName: Value(program.components[i].sourceTankName),
              productId: Value(program.components[i].productId),
              ratioPercent: Value(program.components[i].ratioPercent),
              density15KgM3: Value(program.components[i].density15KgM3),
              quantityLiters: Value(program.components[i].quantityLiters),
              sortOrder: Value(i),
            ),
        ]);
      });
    }
  }

  @override
  Future<void> saveBlendProgram(BlendProgram program) =>
      _db.transaction(() => _writeBlendProgram(program));

  @override
  Future<void> deleteBlendProgram(String id) =>
      (_db.delete(_db.blendPrograms)..where((p) => p.id.equals(id))).go();

  SavedDraft _draftFromRow(SavedDraftRow r) => SavedDraft(
    id: r.id,
    moduleKey: r.moduleKey,
    moduleTitle: r.moduleTitle,
    contextKey: r.contextKey,
    payloadJson: r.payloadJson,
    updatedAt: r.updatedAt,
  );

  @override
  Stream<List<SavedDraft>> watchDrafts() {
    final q = _db.select(_db.savedDrafts)
      ..orderBy([(d) => OrderingTerm.desc(d.updatedAt)]);
    return q.watch().map((rows) => rows.map(_draftFromRow).toList());
  }

  @override
  Future<List<SavedDraft>> listDrafts() async {
    final rows = await (_db.select(
      _db.savedDrafts,
    )..orderBy([(d) => OrderingTerm.desc(d.updatedAt)])).get();
    return rows.map(_draftFromRow).toList();
  }

  @override
  Future<SavedDraft?> getDraft(String moduleKey, String contextKey) async {
    final row =
        await (_db.select(_db.savedDrafts)..where(
              (d) =>
                  d.moduleKey.equals(moduleKey) &
                  d.contextKey.equals(contextKey),
            ))
            .getSingleOrNull();
    return row == null ? null : _draftFromRow(row);
  }

  @override
  Future<void> saveDraft(SavedDraft draft) async {
    final existing = await getDraft(draft.moduleKey, draft.contextKey);
    await _db
        .into(_db.savedDrafts)
        .insertOnConflictUpdate(
          SavedDraftsCompanion.insert(
            id: existing?.id ?? draft.id,
            moduleKey: draft.moduleKey,
            moduleTitle: draft.moduleTitle,
            contextKey: Value(draft.contextKey),
            payloadJson: draft.payloadJson,
            updatedAt: Value(DateTime.now()),
          ),
        );
  }

  @override
  Future<void> deleteDraft(String id) =>
      (_db.delete(_db.savedDrafts)..where((d) => d.id.equals(id))).go();

  @override
  Future<void> replaceOperationsData({
    required List<BulkDipSheet> bulkDipSheets,
    required List<TransferLog> transferLogs,
    required List<BlendProgram> blendPrograms,
    required List<SavedDraft> drafts,
  }) => _db.transaction(
    () => _replaceOperationsData(
      bulkDipSheets,
      transferLogs,
      blendPrograms,
      drafts,
    ),
  );

  Future<void> _replaceOperationsData(
    List<BulkDipSheet> bulkDipSheets,
    List<TransferLog> transferLogs,
    List<BlendProgram> blendPrograms,
    List<SavedDraft> drafts,
  ) async {
    await _db.delete(_db.bulkDipEntries).go();
    await _db.delete(_db.bulkDipSheets).go();
    await _db.delete(_db.transferLogs).go();
    await _db.delete(_db.blendComponents).go();
    await _db.delete(_db.blendPrograms).go();
    await _db.delete(_db.savedDrafts).go();
    for (final sheet in bulkDipSheets) {
      await _writeBulkDipSheet(sheet);
    }
    for (final log in transferLogs) {
      await _db.into(_db.transferLogs).insert(_transferCompanion(log));
    }
    for (final program in blendPrograms) {
      await _writeBlendProgram(program);
    }
    for (final draft in drafts) {
      await _db
          .into(_db.savedDrafts)
          .insert(
            SavedDraftsCompanion.insert(
              id: draft.id,
              moduleKey: draft.moduleKey,
              moduleTitle: draft.moduleTitle,
              contextKey: Value(draft.contextKey),
              payloadJson: draft.payloadJson,
              updatedAt: Value(draft.updatedAt ?? DateTime.now()),
            ),
          );
    }
  }

  /// Backup import: master + operations replaced in ONE transaction,
  /// so a failure cannot leave new tanks with old operations (or the
  /// reverse). Settings/PIN are never touched.
  @override
  Future<void> replaceAllData({
    required List<Tank> tanks,
    required List<Product> products,
    required List<BulkDipSheet> bulkDipSheets,
    required List<TransferLog> transferLogs,
    required List<BlendProgram> blendPrograms,
    required List<SavedDraft> drafts,
    ProcessData process = const ProcessData(),
  }) => _db.transaction(() async {
    await _replaceMasterData(tanks, products);
    await _replaceOperationsData(
      bulkDipSheets,
      transferLogs,
      blendPrograms,
      drafts,
    );
    await _replaceProcessData(process);
  });

  // ---- Step 4 process / reporting ----------------------------------
  // Singleton JSON docs live in settings under process keys.
  static const _productionSetupKey = 'process.production_setup_json';
  static const _cruTablesKey = 'process.cru_tables_json';

  @override
  Future<String?> getProductionSetupJson() => getSetting(_productionSetupKey);

  @override
  Future<void> setProductionSetupJson(String? json) => json == null
      ? deleteSetting(_productionSetupKey)
      : setSetting(_productionSetupKey, json);

  @override
  Future<String?> getCruTablesJson() => getSetting(_cruTablesKey);

  @override
  Future<void> setCruTablesJson(String? json) => json == null
      ? deleteSetting(_cruTablesKey)
      : setSetting(_cruTablesKey, json);

  @override
  Future<List<ProductionDay>> listProductionDays() async {
    final rows = await (_db.select(
      _db.productionDays,
    )..orderBy([(d) => OrderingTerm.desc(d.dateStr)])).get();
    return [
      for (final r in rows)
        ProductionDay(
          id: r.id,
          dateStr: r.dateStr,
          basis: r.basis,
          totalFeedLiters: r.totalFeedLiters,
          totalProductLiters: r.totalProductLiters,
          lossPercent: r.lossPercent,
          payloadJson: r.payloadJson,
          updatedAt: r.updatedAt,
        ),
    ];
  }

  ProductionDaysCompanion _productionDayCompanion(ProductionDay d) =>
      ProductionDaysCompanion.insert(
        id: d.id,
        dateStr: d.dateStr,
        basis: Value(d.basis),
        totalFeedLiters: Value(d.totalFeedLiters),
        totalProductLiters: Value(d.totalProductLiters),
        lossPercent: Value(d.lossPercent),
        payloadJson: d.payloadJson,
        updatedAt: Value(DateTime.now()),
      );

  @override
  Future<void> saveProductionDay(ProductionDay day) => _db
      .into(_db.productionDays)
      .insertOnConflictUpdate(_productionDayCompanion(day));

  @override
  Future<void> deleteProductionDay(String id) =>
      (_db.delete(_db.productionDays)..where((d) => d.id.equals(id))).go();

  @override
  Future<List<LossReportRecord>> listLossReports() async {
    final rows = await (_db.select(
      _db.lossReports,
    )..orderBy([(r) => OrderingTerm.desc(r.updatedAt)])).get();
    return [
      for (final r in rows)
        LossReportRecord(
          id: r.id,
          startTime: r.startTime,
          endTime: r.endTime,
          mode: r.mode,
          totalFeedLiters: r.totalFeedLiters,
          totalProductLiters: r.totalProductLiters,
          lossPercent: r.lossPercent,
          flag: r.flag,
          payloadJson: r.payloadJson,
          updatedAt: r.updatedAt,
        ),
    ];
  }

  LossReportsCompanion _lossReportCompanion(LossReportRecord r) =>
      LossReportsCompanion.insert(
        id: r.id,
        startTime: r.startTime,
        endTime: r.endTime,
        mode: Value(r.mode),
        totalFeedLiters: Value(r.totalFeedLiters),
        totalProductLiters: Value(r.totalProductLiters),
        lossPercent: Value(r.lossPercent),
        flag: Value(r.flag),
        payloadJson: r.payloadJson,
        updatedAt: Value(DateTime.now()),
      );

  @override
  Future<void> saveLossReport(LossReportRecord report) => _db
      .into(_db.lossReports)
      .insertOnConflictUpdate(_lossReportCompanion(report));

  @override
  Future<void> deleteLossReport(String id) =>
      (_db.delete(_db.lossReports)..where((r) => r.id.equals(id))).go();

  @override
  Future<List<Chemical>> listChemicals() async {
    final rows = await (_db.select(
      _db.chemicals,
    )..orderBy([(c) => OrderingTerm.asc(c.name)])).get();
    return [
      for (final r in rows)
        Chemical(
          id: r.id,
          name: r.name,
          densityKgL: r.densityKgL,
          activeFractionPercent: r.activeFractionPercent,
          elementFactor: r.elementFactor,
          basisStreamName: r.basisStreamName,
          targetWtPpm: r.targetWtPpm,
          minPpm: r.minPpm,
          maxPpm: r.maxPpm,
          payloadJson: r.payloadJson,
        ),
    ];
  }

  ChemicalsCompanion _chemicalCompanion(Chemical c) =>
      ChemicalsCompanion.insert(
        id: c.id,
        name: c.name,
        densityKgL: c.densityKgL,
        activeFractionPercent: c.activeFractionPercent,
        elementFactor: Value(c.elementFactor),
        basisStreamName: Value(c.basisStreamName),
        targetWtPpm: Value(c.targetWtPpm),
        minPpm: Value(c.minPpm),
        maxPpm: Value(c.maxPpm),
        payloadJson: Value(c.payloadJson),
      );

  @override
  Future<void> saveChemical(Chemical chemical) => _db
      .into(_db.chemicals)
      .insertOnConflictUpdate(_chemicalCompanion(chemical));

  @override
  Future<void> deleteChemical(String id) =>
      (_db.delete(_db.chemicals)..where((c) => c.id.equals(id))).go();

  @override
  Future<List<DosingTank>> listDosingTanks() async {
    final rows = await (_db.select(
      _db.dosingTanks,
    )..orderBy([(t) => OrderingTerm.asc(t.name)])).get();
    return [
      for (final r in rows)
        DosingTank(
          id: r.id,
          name: r.name,
          diameterMm: r.diameterMm,
          heightMm: r.heightMm,
          overrideLitresPerMm: r.overrideLitresPerMm,
          linkedChemicalName: r.linkedChemicalName,
          payloadJson: r.payloadJson,
        ),
    ];
  }

  DosingTanksCompanion _dosingTankCompanion(DosingTank t) =>
      DosingTanksCompanion.insert(
        id: t.id,
        name: t.name,
        diameterMm: t.diameterMm,
        heightMm: t.heightMm,
        overrideLitresPerMm: Value(t.overrideLitresPerMm),
        linkedChemicalName: Value(t.linkedChemicalName),
        payloadJson: Value(t.payloadJson),
      );

  @override
  Future<void> saveDosingTank(DosingTank tank) => _db
      .into(_db.dosingTanks)
      .insertOnConflictUpdate(_dosingTankCompanion(tank));

  @override
  Future<void> deleteDosingTank(String id) =>
      (_db.delete(_db.dosingTanks)..where((t) => t.id.equals(id))).go();

  @override
  Future<List<InjectionRecord>> listInjectionRecords() async {
    final rows = await (_db.select(
      _db.injectionRecords,
    )..orderBy([(r) => OrderingTerm.desc(r.dateStr)])).get();
    return [
      for (final r in rows)
        InjectionRecord(
          id: r.id,
          dateStr: r.dateStr,
          chemicalName: r.chemicalName,
          tankName: r.tankName,
          dosingLitersPerHour: r.dosingLitersPerHour,
          dosingMmPerDay: r.dosingMmPerDay,
          basisStreamKgHr: r.basisStreamKgHr,
          wtPpm: r.wtPpm,
          status: r.status,
          payloadJson: r.payloadJson,
          updatedAt: r.updatedAt,
        ),
    ];
  }

  InjectionRecordsCompanion _injectionCompanion(InjectionRecord r) =>
      InjectionRecordsCompanion.insert(
        id: r.id,
        dateStr: r.dateStr,
        chemicalName: r.chemicalName,
        tankName: r.tankName,
        dosingLitersPerHour: Value(r.dosingLitersPerHour),
        dosingMmPerDay: Value(r.dosingMmPerDay),
        basisStreamKgHr: Value(r.basisStreamKgHr),
        wtPpm: Value(r.wtPpm),
        status: Value(r.status),
        payloadJson: r.payloadJson,
        updatedAt: Value(DateTime.now()),
      );

  @override
  Future<void> saveInjectionRecord(InjectionRecord record) => _db
      .into(_db.injectionRecords)
      .insertOnConflictUpdate(_injectionCompanion(record));

  @override
  Future<void> deleteInjectionRecord(String id) =>
      (_db.delete(_db.injectionRecords)..where((r) => r.id.equals(id))).go();

  @override
  Future<List<SolutionPreset>> listSolutionPresets() async {
    final rows = await (_db.select(
      _db.solutionPresets,
    )..orderBy([(p) => OrderingTerm.asc(p.name)])).get();
    return [
      for (final r in rows)
        SolutionPreset(
          id: r.id,
          name: r.name,
          neatChemicalName: r.neatChemicalName,
          neatDensityKgL: r.neatDensityKgL,
          solventName: r.solventName,
          strengthPercent: r.strengthPercent,
          basis: r.basis,
          defaultTankName: r.defaultTankName,
          drumSizeKg: r.drumSizeKg,
          payloadJson: r.payloadJson,
        ),
    ];
  }

  SolutionPresetsCompanion _presetCompanion(SolutionPreset p) =>
      SolutionPresetsCompanion.insert(
        id: p.id,
        name: p.name,
        neatChemicalName: p.neatChemicalName,
        neatDensityKgL: p.neatDensityKgL,
        solventName: p.solventName,
        strengthPercent: p.strengthPercent,
        basis: Value(p.basis),
        defaultTankName: Value(p.defaultTankName),
        drumSizeKg: Value(p.drumSizeKg),
        payloadJson: Value(p.payloadJson),
      );

  @override
  Future<void> saveSolutionPreset(SolutionPreset preset) => _db
      .into(_db.solutionPresets)
      .insertOnConflictUpdate(_presetCompanion(preset));

  @override
  Future<void> deleteSolutionPreset(String id) =>
      (_db.delete(_db.solutionPresets)..where((p) => p.id.equals(id))).go();

  @override
  Future<List<SolutionBatch>> listSolutionBatches() async {
    final rows = await (_db.select(
      _db.solutionBatches,
    )..orderBy([(b) => OrderingTerm.desc(b.updatedAt)])).get();
    return [
      for (final r in rows)
        SolutionBatch(
          id: r.id,
          dateTime: r.dateTimeStr,
          presetName: r.presetName,
          plannedStrengthPercent: r.plannedStrengthPercent,
          actualStrengthPercent: r.actualStrengthPercent,
          neatVolumeLiters: r.neatVolumeLiters,
          solventVolumeLiters: r.solventVolumeLiters,
          totalVolumeLiters: r.totalVolumeLiters,
          tankName: r.tankName,
          payloadJson: r.payloadJson,
          updatedAt: r.updatedAt,
        ),
    ];
  }

  SolutionBatchesCompanion _batchCompanion(SolutionBatch b) =>
      SolutionBatchesCompanion.insert(
        id: b.id,
        dateTimeStr: b.dateTime,
        presetName: b.presetName,
        plannedStrengthPercent: Value(b.plannedStrengthPercent),
        actualStrengthPercent: Value(b.actualStrengthPercent),
        neatVolumeLiters: Value(b.neatVolumeLiters),
        solventVolumeLiters: Value(b.solventVolumeLiters),
        totalVolumeLiters: Value(b.totalVolumeLiters),
        tankName: Value(b.tankName),
        payloadJson: b.payloadJson,
        updatedAt: Value(DateTime.now()),
      );

  @override
  Future<void> saveSolutionBatch(SolutionBatch batch) => _db
      .into(_db.solutionBatches)
      .insertOnConflictUpdate(_batchCompanion(batch));

  @override
  Future<void> deleteSolutionBatch(String id) =>
      (_db.delete(_db.solutionBatches)..where((b) => b.id.equals(id))).go();

  @override
  Future<List<CruBed>> listCruBeds() async {
    final rows = await (_db.select(
      _db.cruBeds,
    )..orderBy([(b) => OrderingTerm.asc(b.sortOrder)])).get();
    return [
      for (final r in rows)
        CruBed(
          id: r.id,
          name: r.name,
          catalystWeightTonnes: r.catalystWeightTonnes,
          inletTempC: r.inletTempC,
          outletTempC: r.outletTempC,
          sortOrder: r.sortOrder,
          payloadJson: r.payloadJson,
        ),
    ];
  }

  CruBedsCompanion _cruBedCompanion(CruBed b) => CruBedsCompanion.insert(
    id: b.id,
    name: b.name,
    catalystWeightTonnes: b.catalystWeightTonnes,
    inletTempC: Value(b.inletTempC),
    outletTempC: Value(b.outletTempC),
    sortOrder: Value(b.sortOrder),
    payloadJson: Value(b.payloadJson),
  );

  @override
  Future<void> saveCruBed(CruBed bed) =>
      _db.into(_db.cruBeds).insertOnConflictUpdate(_cruBedCompanion(bed));

  @override
  Future<void> deleteCruBed(String id) =>
      (_db.delete(_db.cruBeds)..where((b) => b.id.equals(id))).go();

  @override
  Future<List<CruRecord>> listCruRecords() async {
    final rows = await (_db.select(
      _db.cruRecords,
    )..orderBy([(r) => OrderingTerm.desc(r.updatedAt)])).get();
    return [
      for (final r in rows)
        CruRecord(
          id: r.id,
          dateTime: r.dateTimeStr,
          ronClear: r.ronClear,
          actualWait: r.actualWait,
          correctedSorWait: r.correctedSorWait,
          activityLoss: r.activityLoss,
          payloadJson: r.payloadJson,
          updatedAt: r.updatedAt,
        ),
    ];
  }

  CruRecordsCompanion _cruRecordCompanion(CruRecord r) =>
      CruRecordsCompanion.insert(
        id: r.id,
        dateTimeStr: r.dateTime,
        ronClear: Value(r.ronClear),
        actualWait: Value(r.actualWait),
        correctedSorWait: Value(r.correctedSorWait),
        activityLoss: Value(r.activityLoss),
        payloadJson: r.payloadJson,
        updatedAt: Value(DateTime.now()),
      );

  @override
  Future<void> saveCruRecord(CruRecord record) => _db
      .into(_db.cruRecords)
      .insertOnConflictUpdate(_cruRecordCompanion(record));

  @override
  Future<void> deleteCruRecord(String id) =>
      (_db.delete(_db.cruRecords)..where((r) => r.id.equals(id))).go();

  @override
  Future<List<N2Reading>> listN2Readings() async {
    final rows = await (_db.select(
      _db.n2Readings,
    )..orderBy([(r) => OrderingTerm.desc(r.updatedAt)])).get();
    return [
      for (final r in rows)
        N2Reading(
          id: r.id,
          tankName: r.tankName,
          heightMm: r.heightMm,
          volume: r.volume,
          dateTime: r.dateTimeStr,
          payloadJson: r.payloadJson,
          updatedAt: r.updatedAt,
        ),
    ];
  }

  N2ReadingsCompanion _n2ReadingCompanion(N2Reading r) =>
      N2ReadingsCompanion.insert(
        id: r.id,
        tankName: r.tankName,
        heightMm: r.heightMm,
        volume: r.volume,
        dateTimeStr: Value(r.dateTime),
        payloadJson: Value(r.payloadJson),
        updatedAt: Value(DateTime.now()),
      );

  @override
  Future<void> saveN2Reading(N2Reading reading) => _db
      .into(_db.n2Readings)
      .insertOnConflictUpdate(_n2ReadingCompanion(reading));

  @override
  Future<void> deleteN2Reading(String id) =>
      (_db.delete(_db.n2Readings)..where((r) => r.id.equals(id))).go();

  @override
  Future<Map<String, List<List<double>>>> listN2RowsByTank() async {
    final rows = await (_db.select(
      _db.n2CalibrationRows,
    )..orderBy([(r) => OrderingTerm.asc(r.heightMm)])).get();
    final out = <String, List<List<double>>>{};
    for (final r in rows) {
      out.putIfAbsent(r.tankName, () => []).add([r.heightMm, r.volume]);
    }
    return out;
  }

  @override
  Future<void> saveN2Rows(String tankName, List<List<double>> rows) =>
      _db.transaction(() async {
        await (_db.delete(
          _db.n2CalibrationRows,
        )..where((r) => r.tankName.equals(tankName))).go();
        if (rows.isNotEmpty) {
          await _db.batch((b) {
            b.insertAll(_db.n2CalibrationRows, [
              for (final pair in rows)
                N2CalibrationRowsCompanion.insert(
                  tankName: tankName,
                  heightMm: pair[0],
                  volume: pair[1],
                ),
            ]);
          });
        }
      });

  @override
  Future<List<ReadingLog>> listReadingLogs() async {
    final rows = await (_db.select(
      _db.readingLogs,
    )..orderBy([(r) => OrderingTerm.desc(r.updatedAt)])).get();
    return [
      for (final r in rows)
        ReadingLog(
          id: r.id,
          tankName: r.tankName,
          dateTime: r.dateTimeStr,
          payloadJson: r.payloadJson,
          updatedAt: r.updatedAt,
        ),
    ];
  }

  ReadingLogsCompanion _readingLogCompanion(ReadingLog r) =>
      ReadingLogsCompanion.insert(
        id: r.id,
        tankName: r.tankName,
        dateTimeStr: r.dateTime,
        payloadJson: r.payloadJson,
        updatedAt: Value(DateTime.now()),
      );

  @override
  Future<ProcessData> loadProcessData() async => ProcessData(
    productionDays: await listProductionDays(),
    productionSetupJson: await getProductionSetupJson(),
    lossReports: await listLossReports(),
    injectionRecords: await listInjectionRecords(),
    solutionPresets: await listSolutionPresets(),
    solutionBatches: await listSolutionBatches(),
    dosingTanks: await listDosingTanks(),
    chemicals: await listChemicals(),
    cruTablesJson: await getCruTablesJson(),
    cruRecords: await listCruRecords(),
    cruBeds: await listCruBeds(),
    readingLogs: await listReadingLogs(),
    n2RowsByTank: await listN2RowsByTank(),
    n2Readings: await listN2Readings(),
  );

  @override
  Future<void> replaceProcessData(ProcessData data) =>
      _db.transaction(() => _replaceProcessData(data));

  Future<void> _replaceProcessData(ProcessData data) async {
    await _db.delete(_db.productionDays).go();
    await _db.delete(_db.lossReports).go();
    await _db.delete(_db.injectionRecords).go();
    await _db.delete(_db.solutionBatches).go();
    await _db.delete(_db.solutionPresets).go();
    await _db.delete(_db.dosingTanks).go();
    await _db.delete(_db.chemicals).go();
    await _db.delete(_db.cruRecords).go();
    await _db.delete(_db.cruBeds).go();
    await _db.delete(_db.n2Readings).go();
    await _db.delete(_db.n2CalibrationRows).go();
    await _db.delete(_db.readingLogs).go();
    for (final d in data.productionDays) {
      await _db.into(_db.productionDays).insert(_productionDayCompanion(d));
    }
    for (final r in data.lossReports) {
      await _db.into(_db.lossReports).insert(_lossReportCompanion(r));
    }
    for (final c in data.chemicals) {
      await _db.into(_db.chemicals).insert(_chemicalCompanion(c));
    }
    for (final t in data.dosingTanks) {
      await _db.into(_db.dosingTanks).insert(_dosingTankCompanion(t));
    }
    for (final r in data.injectionRecords) {
      await _db.into(_db.injectionRecords).insert(_injectionCompanion(r));
    }
    for (final p in data.solutionPresets) {
      await _db.into(_db.solutionPresets).insert(_presetCompanion(p));
    }
    for (final b in data.solutionBatches) {
      await _db.into(_db.solutionBatches).insert(_batchCompanion(b));
    }
    for (final b in data.cruBeds) {
      await _db.into(_db.cruBeds).insert(_cruBedCompanion(b));
    }
    for (final r in data.cruRecords) {
      await _db.into(_db.cruRecords).insert(_cruRecordCompanion(r));
    }
    for (final r in data.n2Readings) {
      await _db.into(_db.n2Readings).insert(_n2ReadingCompanion(r));
    }
    for (final entry in data.n2RowsByTank.entries) {
      if (entry.value.isEmpty) continue;
      await _db.batch((b) {
        b.insertAll(_db.n2CalibrationRows, [
          for (final pair in entry.value)
            N2CalibrationRowsCompanion.insert(
              tankName: entry.key,
              heightMm: pair[0],
              volume: pair[1],
            ),
        ]);
      });
    }
    for (final r in data.readingLogs) {
      await _db.into(_db.readingLogs).insert(_readingLogCompanion(r));
    }
    await setProductionSetupJson(data.productionSetupJson);
    await setCruTablesJson(data.cruTablesJson);
  }
}
