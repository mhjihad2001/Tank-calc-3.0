import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

/// Schema v3 (v1: master data; v2: Step 3 operations; v3: Step 4
/// process/reporting tables).
/// Migration policy: every schema change ships an explicit
/// MigrationStrategy step + a migration test. There is NO destructive
/// fallback (the old app wiped its Room DB on schema change).
@DataClassName('TankRow')
class Tanks extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  TextColumn get type => text().withDefault(const Constant('PRODUCT'))();
  TextColumn get shape => text().withDefault(const Constant('VERTICAL'))();
  TextColumn get productId => text().nullable().references(
    Products,
    #id,
    onDelete: KeyAction.setNull,
  )();
  RealColumn get maxVolumeLiters => real().nullable()();
  BoolColumn get isDemo => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ProductRow')
class Products extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  TextColumn get shortCode => text().withLength(min: 1, max: 20)();
  TextColumn get category => text().withDefault(const Constant('PRODUCT'))();
  RealColumn get density15KgM3 => real().nullable()();
  TextColumn get colorHex => text().withDefault(const Constant('#1565C0'))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  BoolColumn get isDemo => boolean().withDefault(const Constant(false))();
  TextColumn get erpReportGroup =>
      text().withDefault(const Constant('Other'))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CalibrationRowData')
class CalibrationRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get tankId =>
      text().references(Tanks, #id, onDelete: KeyAction.cascade)();
  RealColumn get dipMm => real()();
  RealColumn get volumeLiters => real()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {tankId, dipMm},
  ];
}

/// Key/value settings (PIN hash+salt, lockout state, preferences).
/// Deliberately NOT a second copy of master data.
@DataClassName('SettingRow')
class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

/// Step 3: one bulk dip sheet (a date's multi-tank dip matrix).
@DataClassName('BulkDipSheetRow')
class BulkDipSheets extends Table {
  TextColumn get id => text()();
  TextColumn get dateStr => text().withLength(min: 10, max: 10)();
  TextColumn get title => text().withDefault(const Constant(''))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BulkDipEntryRow')
class BulkDipEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get sheetId =>
      text().references(BulkDipSheets, #id, onDelete: KeyAction.cascade)();

  /// Tank id at save time; name is kept so history survives tank edits.
  TextColumn get tankId => text()();
  TextColumn get tankName => text()();
  TextColumn get productName => text().nullable()();
  RealColumn get dipMm => real().nullable()();
  RealColumn get waterDipMm => real().nullable()();
  RealColumn get volumeLiters => real().nullable()();
  RealColumn get waterVolumeLiters => real().nullable()();
  RealColumn get netVolumeLiters => real().nullable()();
  TextColumn get status => text().withDefault(const Constant('ok'))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  List<Set<Column>> get uniqueKeys => [
    {sheetId, tankId},
  ];
}

@DataClassName('TransferLogRow')
class TransferLogs extends Table {
  TextColumn get id => text()();
  DateTimeColumn get occurredAt => dateTime().named('date_time')();
  TextColumn get sourceTankId => text()();
  TextColumn get sourceTankName => text()();
  TextColumn get destTankId => text()();
  TextColumn get destTankName => text()();
  TextColumn get productName => text().nullable()();
  TextColumn get mode => text().withDefault(const Constant('DIP'))();
  RealColumn get sourceBeforeDipMm => real().nullable()();
  RealColumn get sourceAfterDipMm => real().nullable()();
  RealColumn get sourceBeforeVolumeLiters => real().nullable()();
  RealColumn get sourceAfterVolumeLiters => real().nullable()();
  RealColumn get destBeforeDipMm => real().nullable()();
  RealColumn get destAfterDipMm => real().nullable()();
  RealColumn get destBeforeVolumeLiters => real().nullable()();
  RealColumn get destAfterVolumeLiters => real().nullable()();
  RealColumn get quantityOutLiters => real().withDefault(const Constant(0))();
  RealColumn get quantityInLiters => real().withDefault(const Constant(0))();
  RealColumn get differenceLiters => real().withDefault(const Constant(0))();
  TextColumn get remarks => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BlendProgramRow')
class BlendPrograms extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  TextColumn get tankId => text().nullable()();
  TextColumn get tankName => text().withDefault(const Constant(''))();
  RealColumn get targetVolumeLiters => real().nullable()();
  RealColumn get targetDensity15KgM3 => real().nullable()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BlendComponentRow')
class BlendComponents extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get programId =>
      text().references(BlendPrograms, #id, onDelete: KeyAction.cascade)();
  TextColumn get componentKey => text()();
  TextColumn get name => text()();
  TextColumn get sourceTankName => text().nullable()();
  TextColumn get productId => text().nullable()();
  RealColumn get ratioPercent => real().withDefault(const Constant(0))();
  RealColumn get density15KgM3 => real().nullable()();
  RealColumn get quantityLiters => real().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

/// Resumable in-progress inputs, one row per module+context.
@DataClassName('SavedDraftRow')
class SavedDrafts extends Table {
  TextColumn get id => text()();
  TextColumn get moduleKey => text()();
  TextColumn get moduleTitle => text()();
  TextColumn get contextKey => text().withDefault(const Constant(''))();
  TextColumn get payloadJson => text()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {moduleKey, contextKey},
  ];
}

/// Step 4 tables. Complex report snapshots (production days, loss
/// reports, CRU records...) keep a JSON payload of inputs + computed
/// result exactly as saved/imported, with typed summary columns for
/// listing. This keeps old-backup records lossless without modelling
/// every nested old-app field as a column (documented tradeoff).
@DataClassName('ProductionDayRow')
class ProductionDays extends Table {
  TextColumn get id => text()();
  TextColumn get dateStr => text().withLength(min: 10, max: 10)();
  TextColumn get basis => text().withDefault(const Constant('NATURAL'))();
  RealColumn get totalFeedLiters => real().nullable()();
  RealColumn get totalProductLiters => real().nullable()();
  RealColumn get lossPercent => real().nullable()();
  TextColumn get payloadJson => text()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('LossReportRow')
class LossReports extends Table {
  TextColumn get id => text()();
  TextColumn get startTime => text()();
  TextColumn get endTime => text()();
  TextColumn get mode => text().withDefault(const Constant('NORMAL'))();
  RealColumn get totalFeedLiters => real().nullable()();
  RealColumn get totalProductLiters => real().nullable()();
  RealColumn get lossPercent => real().nullable()();
  TextColumn get flag => text().withDefault(const Constant(''))();
  TextColumn get payloadJson => text()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ChemicalRow')
class Chemicals extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  RealColumn get densityKgL => real()();
  RealColumn get activeFractionPercent => real()();
  RealColumn get elementFactor => real().withDefault(const Constant(1))();
  TextColumn get basisStreamName => text().withDefault(const Constant(''))();
  RealColumn get targetWtPpm => real().withDefault(const Constant(0))();
  RealColumn get minPpm => real().withDefault(const Constant(0))();
  RealColumn get maxPpm => real().withDefault(const Constant(0))();
  TextColumn get payloadJson => text().withDefault(const Constant('{}'))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('DosingTankRow')
class DosingTanks extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  RealColumn get diameterMm => real()();
  RealColumn get heightMm => real()();
  RealColumn get overrideLitresPerMm => real().nullable()();
  TextColumn get linkedChemicalName => text().withDefault(const Constant(''))();
  TextColumn get payloadJson => text().withDefault(const Constant('{}'))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('InjectionRecordRow')
class InjectionRecords extends Table {
  TextColumn get id => text()();
  TextColumn get dateStr => text()();
  TextColumn get chemicalName => text()();
  TextColumn get tankName => text()();
  RealColumn get dosingLitersPerHour => real().nullable()();
  RealColumn get dosingMmPerDay => real().nullable()();
  RealColumn get basisStreamKgHr => real().nullable()();
  RealColumn get wtPpm => real().nullable()();
  TextColumn get status => text().withDefault(const Constant(''))();
  TextColumn get payloadJson => text()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('SolutionPresetRow')
class SolutionPresets extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  TextColumn get neatChemicalName => text()();
  RealColumn get neatDensityKgL => real()();
  TextColumn get solventName => text()();
  RealColumn get strengthPercent => real()();
  TextColumn get basis => text().withDefault(const Constant('VOLUME'))();
  TextColumn get defaultTankName => text().withDefault(const Constant(''))();
  RealColumn get drumSizeKg => real().withDefault(const Constant(200))();
  TextColumn get payloadJson => text().withDefault(const Constant('{}'))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('SolutionBatchRow')
class SolutionBatches extends Table {
  TextColumn get id => text()();
  TextColumn get dateTimeStr => text().named('date_time')();
  TextColumn get presetName => text()();
  RealColumn get plannedStrengthPercent => real().nullable()();
  RealColumn get actualStrengthPercent => real().nullable()();
  RealColumn get neatVolumeLiters => real().nullable()();
  RealColumn get solventVolumeLiters => real().nullable()();
  RealColumn get totalVolumeLiters => real().nullable()();
  TextColumn get tankName => text().withDefault(const Constant(''))();
  TextColumn get payloadJson => text()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CruBedRow')
class CruBeds extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  RealColumn get catalystWeightTonnes => real()();
  RealColumn get inletTempC => real().withDefault(const Constant(490))();
  RealColumn get outletTempC => real().withDefault(const Constant(430))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  TextColumn get payloadJson => text().withDefault(const Constant('{}'))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CruRecordRow')
class CruRecords extends Table {
  TextColumn get id => text()();
  TextColumn get dateTimeStr => text().named('date_time')();
  RealColumn get ronClear => real().nullable()();
  RealColumn get actualWait => real().nullable()();
  RealColumn get correctedSorWait => real().nullable()();
  RealColumn get activityLoss => real().nullable()();
  TextColumn get payloadJson => text()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('N2ReadingRow')
class N2Readings extends Table {
  TextColumn get id => text()();
  TextColumn get tankName => text()();
  RealColumn get heightMm => real()();
  RealColumn get volume => real()();
  TextColumn get dateTimeStr =>
      text().named('date_time').withDefault(const Constant(''))();
  TextColumn get payloadJson => text().withDefault(const Constant('{}'))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

/// N2 water-column calibration rows per tank (old calibration.n2).
@DataClassName('N2CalibrationRowData')
class N2CalibrationRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get tankName => text()();
  RealColumn get heightMm => real()();
  RealColumn get volume => real()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {tankName, heightMm},
  ];
}

@DataClassName('ReadingLogRow')
class ReadingLogs extends Table {
  TextColumn get id => text()();
  TextColumn get tankName => text()();
  TextColumn get dateTimeStr => text().named('date_time')();
  TextColumn get payloadJson => text()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    Tanks,
    Products,
    CalibrationRows,
    Settings,
    BulkDipSheets,
    BulkDipEntries,
    TransferLogs,
    BlendPrograms,
    BlendComponents,
    SavedDrafts,
    ProductionDays,
    LossReports,
    Chemicals,
    DosingTanks,
    InjectionRecords,
    SolutionPresets,
    SolutionBatches,
    CruBeds,
    CruRecords,
    N2Readings,
    N2CalibrationRows,
    ReadingLogs,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  AppDatabase.defaults()
    : super(
        driftDatabase(
          name: 'tank_calc',
          web: DriftWebOptions(
            sqlite3Wasm: Uri.parse('sqlite3.wasm'),
            driftWorker: Uri.parse('drift_worker.js'),
          ),
        ),
      );

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        // Step 3 operations tables; v1 master data is untouched.
        await m.createTable(bulkDipSheets);
        await m.createTable(bulkDipEntries);
        await m.createTable(transferLogs);
        await m.createTable(blendPrograms);
        await m.createTable(blendComponents);
        await m.createTable(savedDrafts);
      }
      if (from < 3) {
        // Step 4 process/reporting tables; earlier data untouched.
        await m.createTable(productionDays);
        await m.createTable(lossReports);
        await m.createTable(chemicals);
        await m.createTable(dosingTanks);
        await m.createTable(injectionRecords);
        await m.createTable(solutionPresets);
        await m.createTable(solutionBatches);
        await m.createTable(cruBeds);
        await m.createTable(cruRecords);
        await m.createTable(n2Readings);
        await m.createTable(n2CalibrationRows);
        await m.createTable(readingLogs);
      }
      if (to > 3) {
        throw StateError('No migration path from schema $from to $to');
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
