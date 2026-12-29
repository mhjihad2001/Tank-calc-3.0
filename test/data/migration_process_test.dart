import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tank_calc/data/backup/backup_service.dart';
import 'package:tank_calc/data/db/app_database.dart';
import 'package:tank_calc/data/repositories/drift_master_repository.dart';
import 'package:tank_calc/domain/entities/process.dart';

/// Creates a schema-v2 database exactly as Step 3 shipped it (master +
/// operations tables) with live data, then opens it with v3 code.
AppDatabase openV2DatabaseWithData() {
  return AppDatabase(
    NativeDatabase.memory(
      setup: (db) {
        db.execute('''
          CREATE TABLE products (
            id TEXT NOT NULL PRIMARY KEY, name TEXT NOT NULL,
            short_code TEXT NOT NULL,
            category TEXT NOT NULL DEFAULT 'PRODUCT',
            density15_kg_m3 REAL,
            color_hex TEXT NOT NULL DEFAULT '#1565C0',
            is_active INTEGER NOT NULL DEFAULT 1,
            is_demo INTEGER NOT NULL DEFAULT 0,
            erp_report_group TEXT NOT NULL DEFAULT 'Other',
            sort_order INTEGER NOT NULL DEFAULT 0,
            updated_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s','now') AS INTEGER))
          );
          CREATE TABLE tanks (
            id TEXT NOT NULL PRIMARY KEY, name TEXT NOT NULL,
            type TEXT NOT NULL DEFAULT 'PRODUCT',
            shape TEXT NOT NULL DEFAULT 'VERTICAL',
            product_id TEXT REFERENCES products(id) ON DELETE SET NULL,
            max_volume_liters REAL,
            is_demo INTEGER NOT NULL DEFAULT 0,
            sort_order INTEGER NOT NULL DEFAULT 0,
            updated_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s','now') AS INTEGER))
          );
          CREATE TABLE calibration_rows (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            tank_id TEXT NOT NULL REFERENCES tanks(id) ON DELETE CASCADE,
            dip_mm REAL NOT NULL, volume_liters REAL NOT NULL,
            UNIQUE(tank_id, dip_mm)
          );
          CREATE TABLE settings (key TEXT NOT NULL PRIMARY KEY, value TEXT NOT NULL);
          CREATE TABLE bulk_dip_sheets (
            id TEXT NOT NULL PRIMARY KEY, date_str TEXT NOT NULL,
            title TEXT NOT NULL DEFAULT '',
            updated_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s','now') AS INTEGER))
          );
          CREATE TABLE bulk_dip_entries (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            sheet_id TEXT NOT NULL REFERENCES bulk_dip_sheets(id) ON DELETE CASCADE,
            tank_id TEXT NOT NULL, tank_name TEXT NOT NULL,
            product_name TEXT, dip_mm REAL, water_dip_mm REAL,
            volume_liters REAL, water_volume_liters REAL,
            net_volume_liters REAL,
            status TEXT NOT NULL DEFAULT 'ok',
            sort_order INTEGER NOT NULL DEFAULT 0,
            UNIQUE(sheet_id, tank_id)
          );
          CREATE TABLE transfer_logs (
            id TEXT NOT NULL PRIMARY KEY, date_time INTEGER NOT NULL,
            source_tank_id TEXT NOT NULL, source_tank_name TEXT NOT NULL,
            dest_tank_id TEXT NOT NULL, dest_tank_name TEXT NOT NULL,
            product_name TEXT, mode TEXT NOT NULL DEFAULT 'DIP',
            source_before_dip_mm REAL, source_after_dip_mm REAL,
            source_before_volume_liters REAL, source_after_volume_liters REAL,
            dest_before_dip_mm REAL, dest_after_dip_mm REAL,
            dest_before_volume_liters REAL, dest_after_volume_liters REAL,
            quantity_out_liters REAL NOT NULL DEFAULT 0,
            quantity_in_liters REAL NOT NULL DEFAULT 0,
            difference_liters REAL NOT NULL DEFAULT 0,
            remarks TEXT NOT NULL DEFAULT ''
          );
          CREATE TABLE blend_programs (
            id TEXT NOT NULL PRIMARY KEY, name TEXT NOT NULL,
            tank_id TEXT, tank_name TEXT NOT NULL DEFAULT '',
            target_volume_liters REAL, target_density15_kg_m3 REAL,
            updated_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s','now') AS INTEGER))
          );
          CREATE TABLE blend_components (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            program_id TEXT NOT NULL REFERENCES blend_programs(id) ON DELETE CASCADE,
            component_key TEXT NOT NULL, name TEXT NOT NULL,
            source_tank_name TEXT, product_id TEXT,
            ratio_percent REAL NOT NULL DEFAULT 0,
            density15_kg_m3 REAL, quantity_liters REAL,
            sort_order INTEGER NOT NULL DEFAULT 0
          );
          CREATE TABLE saved_drafts (
            id TEXT NOT NULL PRIMARY KEY, module_key TEXT NOT NULL,
            module_title TEXT NOT NULL,
            context_key TEXT NOT NULL DEFAULT '',
            payload_json TEXT NOT NULL,
            updated_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s','now') AS INTEGER)),
            UNIQUE(module_key, context_key)
          );
          INSERT INTO products (id, name, short_code, density15_kg_m3)
            VALUES ('p1', 'MS', 'MS', 745);
          INSERT INTO tanks (id, name, product_id) VALUES ('t1', 'T-101', 'p1');
          INSERT INTO calibration_rows (tank_id, dip_mm, volume_liters)
            VALUES ('t1', 0, 0), ('t1', 1000, 102400);
          INSERT INTO settings (key, value) VALUES ('pin_hash', 'keep-me');
          INSERT INTO bulk_dip_sheets (id, date_str, title)
            VALUES ('s1', '2026-12-28', 'Morning');
          INSERT INTO saved_drafts (id, module_key, module_title, payload_json)
            VALUES ('d1', 'transfer', 'Tank Transfer', '{}');
          PRAGMA user_version = 2;
        ''');
      },
    ),
  );
}

String oldBackupWithProcess() {
  final payload = <String, dynamic>{
    'tanks': [
      {'id': 't1', 'name': 'T-501A', 'type': 'FEED'},
    ],
    'calibration': {
      'dip': <String, dynamic>{},
      'fraction': <String, dynamic>{},
      'n2': {
        'T-512A': [
          [0.0, 0.0],
          [100.0, 1250.0],
        ],
      },
    },
    'products': <dynamic>[],
    'settings': {'passwordHash': 'must-never-import'},
    'productionReportSetup': {
      'vccTable': [
        {'lowerBound': 0.627, 'coefficient': 0.00152},
      ],
    },
    'productionReportDays': [
      {'id': 'day1', 'dateStr': '2026-12-28', 'tankEntries': {}},
    ],
    'lossReports': [
      {
        'id': 'lr1',
        'mode': 'TEMP_30C',
        'startTime': '2026-12-27 10:00',
        'endTime': '2026-12-28 10:00',
        'totalFeed': 150000.0,
        'totalProduct': 148000.0,
        'lossPercent': 1.33,
        'flag': 'GREEN (Normal)',
      },
    ],
    'chemicals': [
      {
        'id': 'c1',
        'name': 'C2Cl4 solution',
        'densityKgL': 0.778,
        'activeFractionPercent': 5.0,
        'elementFactor': 0.885,
        'targetWtPpm': 1.0,
        'minPpm': 0.2,
        'maxPpm': 1.0,
      },
    ],
    'dosingTanks': [
      {
        'id': 'dt1',
        'name': 'Dosing-1',
        'diameterMm': 1000.0,
        'heightMm': 1500.0,
        'linkedChemicalName': 'C2Cl4 solution',
      },
    ],
    'injectionRecords': [
      {
        'id': 'inj1',
        'date': '2026-12-28',
        'tankName': 'Dosing-1',
        'chemicalName': 'C2Cl4 solution',
        'dosingMmDay': 12.0,
        'dosingLHr': 0.39,
        'basisStreamKgHr': 50000.0,
        'wtPpm': 0.27,
        'status': 'OK',
      },
    ],
    'solutionPresets': [
      {
        'id': 'sp1',
        'name': 'DMDS 16.5%',
        'neatChemicalName': 'DMDS',
        'neatDensityKgL': 1.06,
        'solventName': 'HN+LN',
        'strengthPercent': 16.5,
        'basisString': 'VOLUME',
        'defaultTankName': 'T-601',
      },
    ],
    'solutionBatches': [
      {
        'id': 'sb1',
        'dateTime': '2026-12-28 08:00',
        'presetName': 'DMDS 16.5%',
        'plannedStrengthPercent': 16.5,
        'neatVolumeL': 165.0,
        'solventVolumeL': 835.0,
        'totalVolumeL': 1000.0,
        'tankName': 'T-601',
      },
    ],
    'cruLookupTables': {'refWhsv': 2.0, 'refPressureBarG': 13.5},
    'cruActivityRecords': [
      {
        'id': 'cru1',
        'dateTime': '2026-12-28 10:00',
        'ronClear': 98.0,
        'actualWait': 510.0,
        'correctedSorWait': 502.1,
        'activityLoss': 7.9,
      },
    ],
    'cruReactorBeds': [
      {
        'id': 'bed1',
        'name': 'R-301',
        'catalystWeightTonnes': 10.0,
        'inletTempC': 490.0,
        'outletTempC': 430.0,
      },
    ],
    'readingLogs': [
      {'id': 'rl1', 'tankName': 'T-501A', 'dateTime': '2026-12-28 09:00'},
    ],
    'editLogs': [
      {'id': 'e1'},
    ],
  };
  final payloadJson = jsonEncode(payload);
  final envelope = {
    'app': 'TankCalc',
    'schemaVersion': 2,
    'createdAt': '2026-12-29 10:00:00',
    'deviceInfo': 'test',
    'manifest': {'exportType': 'FULL_BACKUP'},
    'checksum': BackupService.sha256Hex(payloadJson),
    'data': null,
  };
  return jsonEncode(envelope)
      .replaceFirst('"data":null', '"data":$payloadJson');
}

void main() {
  test('v2 → v3 migration preserves master, operations and PIN', () async {
    final db = openV2DatabaseWithData();
    addTearDown(db.close);
    final repo = DriftMasterRepository(db);

    expect(db.schemaVersion, 3);
    expect((await repo.listTanks()).single.name, 'T-101');
    expect(await repo.getSetting('pin_hash'), 'keep-me');
    expect((await repo.listBulkDipSheets()).single.dateStr, '2026-12-28');
    expect((await repo.listDrafts()).single.moduleKey, 'transfer');

    // New v3 tables exist and start empty.
    final process = await repo.loadProcessData();
    expect(process.isEmpty, isTrue);

    // And are writable.
    await repo.saveProductionDay(
      const ProductionDay(
        id: 'day-1',
        dateStr: '2026-12-29',
        totalFeedLiters: 150000,
        payloadJson: '{}',
      ),
    );
    expect((await repo.listProductionDays()).single.dateStr, '2026-12-29');
  });

  test('old backup Step 4 sections imported with counts', () {
    final preview = BackupService.parseAndValidate(oldBackupWithProcess());
    final p = preview.process;
    expect(p.productionDays.single.dateStr, '2026-12-28');
    expect(p.productionSetupJson, isNotNull);
    expect(p.lossReports.single.flag, 'GREEN (Normal)');
    expect(p.chemicals.single.elementFactor, 0.885);
    expect(p.dosingTanks.single.diameterMm, 1000);
    expect(p.injectionRecords.single.wtPpm, 0.27);
    expect(p.solutionPresets.single.strengthPercent, 16.5);
    expect(p.solutionBatches.single.totalVolumeLiters, 1000);
    expect(p.cruTablesJson, isNotNull);
    expect(p.cruRecords.single.activityLoss, 7.9);
    expect(p.cruBeds.single.name, 'R-301');
    expect(p.readingLogs.single.tankName, 'T-501A');
    expect(p.n2RowsByTank['T-512A']!.length, 2);
    // Edit logs + settings warned, never imported.
    expect(preview.warnings.any((w) => w.contains('edit log')), isTrue);
    expect(preview.warnings.any((w) => w.contains('settings/PIN')), isTrue);
  });

  test('process data round-trips through DB + export + re-import', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final repo = DriftMasterRepository(db);

    final preview = BackupService.parseAndValidate(oldBackupWithProcess());
    await repo.replaceAllData(
      tanks: preview.tanks,
      products: preview.products,
      bulkDipSheets: preview.bulkDipSheets,
      transferLogs: preview.transferLogs,
      blendPrograms: preview.blendPrograms,
      drafts: preview.drafts,
      process: preview.process,
    );
    await repo.setSetting('pin_hash', 'keep-me');

    final loaded = await repo.loadProcessData();
    expect(loaded.lossReports.single.id, 'lr1');
    expect(loaded.chemicals.single.name, 'C2Cl4 solution');
    expect(loaded.n2RowsByTank['T-512A']!.length, 2);
    expect(await repo.getSetting('pin_hash'), 'keep-me');

    final exported = BackupService.buildExport(
      tanks: await repo.listTanks(),
      products: await repo.listProducts(),
      process: loaded,
    );
    final reparsed = BackupService.parseAndValidate(exported);
    expect(reparsed.process.productionDays.length, 1);
    expect(reparsed.process.lossReports.single.totalFeedLiters, 150000);
    expect(reparsed.process.injectionRecords.single.id, 'inj1');
    expect(reparsed.process.cruRecords.single.id, 'cru1');
    expect(reparsed.process.n2RowsByTank['T-512A']!.length, 2);
    // Payload preserved losslessly (old field names intact).
    expect(
      reparsed.process.lossReports.single.payloadJson,
      contains('"totalFeed"'),
    );
  });

  test('replaceProcessData is atomic replace, settings untouched', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final repo = DriftMasterRepository(db);
    await repo.setSetting('pin_hash', 'keep-me');
    await repo.saveChemical(
      const Chemical(
        id: 'c-old',
        name: 'Old',
        densityKgL: 1,
        activeFractionPercent: 100,
      ),
    );
    await repo.replaceProcessData(
      const ProcessData(
        chemicals: [
          Chemical(
            id: 'c-new',
            name: 'New',
            densityKgL: 0.9,
            activeFractionPercent: 10,
          ),
        ],
      ),
    );
    expect((await repo.listChemicals()).single.id, 'c-new');
    expect(await repo.getSetting('pin_hash'), 'keep-me');
  });
}
