import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tank_calc/data/db/app_database.dart';
import 'package:tank_calc/data/repositories/drift_master_repository.dart';
import 'package:tank_calc/domain/entities/operations.dart';
import 'package:tank_calc/domain/entities/tank.dart';

/// Creates a schema-v1 database exactly as Step 2 shipped it, with
/// live master data, then opens it with the v2 code.
AppDatabase openV1DatabaseWithData() {
  return AppDatabase(
    NativeDatabase.memory(
      setup: (db) {
        db.execute('''
          CREATE TABLE products (
            id TEXT NOT NULL PRIMARY KEY,
            name TEXT NOT NULL,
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
            id TEXT NOT NULL PRIMARY KEY,
            name TEXT NOT NULL,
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
            dip_mm REAL NOT NULL,
            volume_liters REAL NOT NULL,
            UNIQUE(tank_id, dip_mm)
          );
          CREATE TABLE settings (
            key TEXT NOT NULL PRIMARY KEY,
            value TEXT NOT NULL
          );
          INSERT INTO products (id, name, short_code, density15_kg_m3)
            VALUES ('p1', 'MS', 'MS', 745);
          INSERT INTO tanks (id, name, product_id, max_volume_liters)
            VALUES ('t1', 'T-101', 'p1', 1000000);
          INSERT INTO calibration_rows (tank_id, dip_mm, volume_liters)
            VALUES ('t1', 0, 0), ('t1', 1000, 102400);
          INSERT INTO settings (key, value) VALUES ('pin_hash', 'keep-me');
          PRAGMA user_version = 1;
        ''');
      },
    ),
  );
}

void main() {
  test('v1 → v3 migration preserves master data and PIN settings', () async {
    final db = openV1DatabaseWithData();
    addTearDown(db.close);
    final repo = DriftMasterRepository(db);

    expect(db.schemaVersion, 3);
    final tanks = await repo.listTanks();
    expect(tanks.single.name, 'T-101');
    expect(tanks.single.calibrationRows.length, 2);
    expect(tanks.single.calibrationTable!.volumeAtDip(500), 51200);
    expect((await repo.listProducts()).single.density15KgM3, 745);
    expect(await repo.getSetting('pin_hash'), 'keep-me');

    // New v2 tables exist and start empty.
    expect(await repo.listBulkDipSheets(), isEmpty);
    expect(await repo.listTransferLogs(), isEmpty);
    expect(await repo.listBlendPrograms(), isEmpty);
    expect(await repo.listDrafts(), isEmpty);
  });

  group('operations repository', () {
    late AppDatabase db;
    late DriftMasterRepository repo;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      repo = DriftMasterRepository(db);
    });
    tearDown(() => db.close());

    test('bulk sheet, transfer, blend program and draft round-trip', () async {
      await repo.saveBulkDipSheet(
        const BulkDipSheet(
          id: 's1',
          dateStr: '2026-12-29',
          title: 'Morning',
          entries: [
            BulkDipEntry(
              tankId: 't1',
              tankName: 'T-101',
              productName: 'MS',
              dipMm: 1000,
              volumeLiters: 102400,
              netVolumeLiters: 102400,
            ),
            BulkDipEntry(
              tankId: 't2',
              tankName: 'T-102',
              dipMm: 500,
              status: 'missing_calibration',
            ),
          ],
        ),
      );
      var sheets = await repo.listBulkDipSheets();
      expect(sheets.single.entries.length, 2);
      expect(sheets.single.entries[1].volumeLiters, isNull);
      expect(sheets.single.entries[1].status, 'missing_calibration');

      // Re-save replaces entries atomically.
      await repo.saveBulkDipSheet(
        const BulkDipSheet(id: 's1', dateStr: '2026-12-29', entries: []),
      );
      sheets = await repo.listBulkDipSheets();
      expect(sheets.single.entries, isEmpty);

      await repo.saveTransferLog(
        TransferLog(
          id: 'tr1',
          dateTime: DateTime(2026, 12, 29, 10),
          sourceTankId: 't1',
          sourceTankName: 'T-101',
          destTankId: 't2',
          destTankName: 'T-102',
          quantityOutLiters: 100000,
          quantityInLiters: 99000,
          differenceLiters: -1000,
        ),
      );
      expect((await repo.listTransferLogs()).single.differenceLiters, -1000);

      await repo.saveBlendProgram(
        const BlendProgram(
          id: 'b1',
          name: 'MS blend',
          tankName: 'T-101',
          targetVolumeLiters: 100000,
          components: [
            BlendComponent(
              id: 'c1',
              name: 'Light',
              ratioPercent: 60,
              density15KgM3: 720,
              quantityLiters: 60000,
            ),
          ],
        ),
      );
      final program = (await repo.listBlendPrograms()).single;
      expect(program.components.single.quantityLiters, 60000);

      // Draft autosave upserts by module+context.
      await repo.saveDraft(
        const SavedDraft(
          id: 'd1',
          moduleKey: 'transfer',
          moduleTitle: 'Tank Transfer',
          payloadJson: '{"a":1}',
        ),
      );
      await repo.saveDraft(
        const SavedDraft(
          id: 'd2',
          moduleKey: 'transfer',
          moduleTitle: 'Tank Transfer',
          payloadJson: '{"a":2}',
        ),
      );
      final drafts = await repo.listDrafts();
      expect(drafts.length, 1);
      expect(drafts.single.payloadJson, '{"a":2}');
      expect((await repo.getDraft('transfer', ''))!.id, 'd1');
    });

    test('replaceAllData swaps master+operations, keeps settings', () async {
      await repo.setSetting('pin_hash', 'keep-me');
      await repo.saveTank(const Tank(id: 'old', name: 'Old'));
      await repo.saveDraft(
        const SavedDraft(
          id: 'd-old',
          moduleKey: 'transfer',
          moduleTitle: 'Tank Transfer',
          payloadJson: '{}',
        ),
      );
      await repo.replaceAllData(
        tanks: const [Tank(id: 'new', name: 'New')],
        products: const [],
        bulkDipSheets: const [],
        transferLogs: const [],
        blendPrograms: const [],
        drafts: const [
          SavedDraft(
            id: 'd-new',
            moduleKey: 'blending',
            moduleTitle: 'Product Blending',
            payloadJson: '{}',
          ),
        ],
      );
      expect((await repo.listTanks()).single.name, 'New');
      expect((await repo.listDrafts()).single.id, 'd-new');
      expect(await repo.getSetting('pin_hash'), 'keep-me');
    });
  });
}
