import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tank_calc/data/db/app_database.dart';
import 'package:tank_calc/data/repositories/drift_master_repository.dart';
import 'package:tank_calc/domain/engines/calibration_engine.dart';
import 'package:tank_calc/domain/entities/product.dart';
import 'package:tank_calc/domain/entities/tank.dart';

void main() {
  late AppDatabase db;
  late DriftMasterRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftMasterRepository(db);
  });
  tearDown(() => db.close());

  test('seed demo data once, clearly marked', () async {
    await repo.seedDemoDataIfEmpty();
    await repo.seedDemoDataIfEmpty();
    final tanks = await repo.listTanks();
    expect(tanks.length, 2);
    expect(tanks.every((t) => t.isDemo), isTrue);
    expect(tanks.first.calibrationRows.length, 11);
    expect((await repo.listProducts()).length, 2);
  });

  test('tank CRUD with calibration rows', () async {
    await repo.saveProduct(
      const Product(id: 'p1', name: 'MS', shortCode: 'MS', density15KgM3: 745),
    );
    await repo.saveTank(
      const Tank(
        id: 't1',
        name: 'T-1',
        productId: 'p1',
        calibrationRows: [
          CalibrationRow(dipMm: 0, volumeLiters: 0),
          CalibrationRow(dipMm: 1000, volumeLiters: 100000),
        ],
      ),
    );
    var tanks = await repo.listTanks();
    expect(tanks.single.calibrationTable!.volumeAtDip(500), 50000);

    // Edit calibration: no stale cache, new values served.
    await repo.saveTank(
      tanks.single.copyWith(
        calibrationRows: const [
          CalibrationRow(dipMm: 0, volumeLiters: 0),
          CalibrationRow(dipMm: 1000, volumeLiters: 120000),
        ],
      ),
    );
    tanks = await repo.listTanks();
    expect(tanks.single.calibrationTable!.volumeAtDip(500), 60000);

    await repo.deleteTank('t1');
    expect(await repo.listTanks(), isEmpty);
  });

  test('deleting product unlinks tanks (FK set null)', () async {
    await repo.saveProduct(
      const Product(id: 'p1', name: 'MS', shortCode: 'MS'),
    );
    await repo.saveTank(const Tank(id: 't1', name: 'T-1', productId: 'p1'));
    await repo.deleteProduct('p1');
    expect((await repo.listTanks()).single.productId, isNull);
  });

  test('replaceMasterData is atomic and keeps settings', () async {
    await repo.setSetting('pin_hash', 'keep-me');
    await repo.saveTank(const Tank(id: 'old', name: 'Old'));
    await repo.replaceMasterData(
      tanks: const [Tank(id: 'new', name: 'New', productId: 'missing')],
      products: const [],
    );
    final tanks = await repo.listTanks();
    expect(tanks.single.name, 'New');
    expect(tanks.single.productId, isNull); // dangling link dropped
    expect(await repo.getSetting('pin_hash'), 'keep-me');
  });
}
