import 'package:flutter_test/flutter_test.dart';
import 'package:tank_calc/domain/engines/blending_engine.dart';
import 'package:tank_calc/domain/engines/bulk_dip_engine.dart';
import 'package:tank_calc/domain/engines/calibration_engine.dart';
import 'package:tank_calc/domain/engines/engine_exception.dart';
import 'package:tank_calc/domain/engines/transfer_engine.dart';
import 'package:tank_calc/domain/entities/operations.dart';

CalibrationTable table(double perMm) => CalibrationTable([
  const CalibrationRow(dipMm: 0, volumeLiters: 0),
  CalibrationRow(dipMm: 10000, volumeLiters: perMm * 10000),
]);

void main() {
  group('bulk dip matrix', () {
    test('golden: volumes, water deduction, product totals', () {
      final result = BulkDipEngine.calculate([
        BulkDipInput(
          tankId: 'a',
          tankName: 'T-A',
          productName: 'MS',
          table: table(100),
          dipMm: 1000,
          waterDipMm: 100,
        ),
        BulkDipInput(
          tankId: 'b',
          tankName: 'T-B',
          productName: 'MS',
          table: table(50),
          dipMm: 2000,
        ),
        BulkDipInput(
          tankId: 'c',
          tankName: 'T-C',
          productName: 'HSD',
          table: table(10),
          dipMm: 500,
        ),
      ]);
      expect(result.rows[0].volumeLiters, 100000);
      expect(result.rows[0].waterVolumeLiters, 10000);
      expect(result.rows[0].netVolumeLiters, 90000);
      expect(result.netTotalsByProduct['MS'], 190000);
      expect(result.netTotalsByProduct['HSD'], 5000);
      expect(result.grandNetTotalLiters, 195000);
      expect(result.isComplete, isTrue);
    });

    test('missing calibration is flagged, not zeroed into totals', () {
      final result = BulkDipEngine.calculate([
        BulkDipInput(
          tankId: 'a',
          tankName: 'T-A',
          productName: 'MS',
          table: table(100),
          dipMm: 1000,
        ),
        const BulkDipInput(
          tankId: 'b',
          tankName: 'T-B',
          productName: 'MS',
          dipMm: 1000, // no table
        ),
        const BulkDipInput(tankId: 'c', tankName: 'T-C'), // no dip
      ]);
      expect(result.rows[1].status, 'missing_calibration');
      expect(result.rows[1].volumeLiters, isNull);
      expect(result.rows[2].status, 'missing_dip');
      expect(result.grandNetTotalLiters, 100000);
      expect(result.flaggedCount, 2);
    });

    test('out-of-range dip and water above product are flagged', () {
      final result = BulkDipEngine.calculate([
        BulkDipInput(
          tankId: 'a',
          tankName: 'T-A',
          table: table(100),
          dipMm: 20000,
        ),
        BulkDipInput(
          tankId: 'b',
          tankName: 'T-B',
          table: table(100),
          dipMm: 100,
          waterDipMm: 200,
        ),
      ]);
      expect(result.rows[0].status, 'out_of_range');
      expect(result.rows[1].status, 'invalid');
      expect(result.grandNetTotalLiters, 0);
    });
  });

  group('tank transfer', () {
    TransferInput input({
      ReadingMode mode = ReadingMode.dip,
      double? srcBeforeDip = 5000,
      double? srcAfterDip = 4000,
      double? dstBeforeDip = 1000,
      double? dstAfterDip = 1900,
      double? staleVolume,
      String destId = 'b',
      String destName = 'T-B',
      double? capacity,
    }) => TransferInput(
      sourceTankId: 'a',
      sourceTankName: 'T-A',
      destTankId: destId,
      destTankName: destName,
      sourceBefore: TankReading(
        mode: mode,
        dipMm: srcBeforeDip,
        volumeLiters: staleVolume,
        table: table(100),
      ),
      sourceAfter: TankReading(
        mode: mode,
        dipMm: srcAfterDip,
        volumeLiters: staleVolume,
        table: table(100),
      ),
      destBefore: TankReading(
        mode: mode,
        dipMm: dstBeforeDip,
        volumeLiters: staleVolume,
        table: table(100),
      ),
      destAfter: TankReading(
        mode: mode,
        dipMm: dstAfterDip,
        volumeLiters: staleVolume,
        table: table(100),
      ),
      destCapacityLiters: capacity,
    );

    test('golden: out/in/difference/ullage', () {
      final r = TransferEngine.calculate(input());
      expect(r.quantityOutLiters, 100000);
      expect(r.quantityInLiters, 90000);
      expect(r.differenceLiters, -10000);
      expect(r.differencePercent, -10);
      expect(r.destUllageAfterLiters, 1000000 - 190000);
    });

    test('regression: dip mode ignores stale volume value', () {
      // Old bug: volume entered first, then mode flipped to dip; the
      // stale 50,000 L won over the dip. Here dip must win.
      final r = TransferEngine.calculate(input(staleVolume: 50000));
      expect(r.sourceBeforeVolumeLiters, 500000);
      expect(r.quantityOutLiters, 100000);
    });

    test('regression: volume mode ignores stale dip value', () {
      final r = TransferEngine.calculate(
        TransferInput(
          sourceTankId: 'a',
          sourceTankName: 'T-A',
          destTankId: 'b',
          destTankName: 'T-B',
          sourceBefore: const TankReading(
            mode: ReadingMode.volume,
            dipMm: 9999,
            volumeLiters: 500000,
          ),
          sourceAfter: const TankReading(
            mode: ReadingMode.volume,
            dipMm: 1,
            volumeLiters: 400000,
          ),
          destBefore: const TankReading(
            mode: ReadingMode.volume,
            volumeLiters: 100000,
          ),
          destAfter: const TankReading(
            mode: ReadingMode.volume,
            volumeLiters: 200000,
          ),
        ),
      );
      expect(r.quantityOutLiters, 100000);
      expect(r.quantityInLiters, 100000);
      expect(r.differenceLiters, 0);
    });

    test('same tank rejected (id and normalized name)', () {
      expect(
        () => TransferEngine.calculate(input(destId: 'a')),
        throwsA(
          isA<EngineException>().having(
            (e) => e.code,
            'code',
            'same_tank_transfer',
          ),
        ),
      );
      expect(
        () => TransferEngine.calculate(input(destId: 'x', destName: ' t-a ')),
        throwsA(isA<EngineException>()),
      );
    });

    test('overfill and reversed readings rejected', () {
      expect(
        () => TransferEngine.calculate(input(capacity: 100000)),
        throwsA(
          isA<EngineException>().having((e) => e.code, 'code', 'dest_overfill'),
        ),
      );
      expect(
        () => TransferEngine.calculate(
          input(srcBeforeDip: 1000, srcAfterDip: 2000),
        ),
        throwsA(
          isA<EngineException>().having((e) => e.code, 'code', 'source_gained'),
        ),
      );
    });
  });

  group('blending', () {
    test('golden: quantities and resulting density', () {
      final r = BlendingEngine.plan(
        destinationTankName: 'T-BLEND',
        targetVolumeLiters: 100000,
        components: const [
          BlendComponentInput(
            name: 'Light',
            sourceTankName: 'T-1',
            ratioPercent: 60,
            density15KgM3: 720,
          ),
          BlendComponentInput(
            name: 'Heavy',
            sourceTankName: 'T-2',
            ratioPercent: 40,
            density15KgM3: 800,
          ),
        ],
      );
      expect(r.components[0].quantityLiters, 60000);
      expect(r.components[1].quantityLiters, 40000);
      expect(r.resultingDensity15KgM3, closeTo(752, 0.001));
      expect(r.netNewVolumeLiters, 100000);
    });

    test('regression: self-blend A→A adds no new volume', () {
      final r = BlendingEngine.plan(
        destinationTankName: 'T-101',
        targetVolumeLiters: 100000,
        components: const [
          BlendComponentInput(
            name: 'Recirc',
            sourceTankName: ' t-101 ',
            ratioPercent: 10,
            density15KgM3: 745,
          ),
          BlendComponentInput(
            name: 'Fresh',
            sourceTankName: 'T-102',
            ratioPercent: 90,
            density15KgM3: 745,
          ),
        ],
      );
      expect(r.components[0].isSelfBlend, isTrue);
      expect(r.netNewVolumeLiters, 90000);
      expect(r.warnings, isNotEmpty);
    });

    test('regression: net production self-blend cancels exactly', () {
      // Old LossEngine invented +10,000 L here.
      final net = BlendingEngine.netProductionLiters(
        tankName: 'T-101',
        initialVolumeLiters: 100000,
        finalVolumeLiters: 100000,
        movements: const [
          BlendMovement(
            fromTankName: 'T-101',
            toTankName: 'T-101',
            quantityLiters: 10000,
          ),
        ],
      );
      expect(net, 0);
    });

    test('regression: destination matching is case-insensitive', () {
      // Blend into "t-101" must count as blend-in for "T-101".
      final net = BlendingEngine.netProductionLiters(
        tankName: 'T-101',
        initialVolumeLiters: 100000,
        finalVolumeLiters: 110000,
        movements: const [
          BlendMovement(
            fromTankName: 'T-102',
            toTankName: ' t-101',
            quantityLiters: 10000,
          ),
        ],
      );
      expect(net, 0);
    });

    test('invalid ratios/densities rejected', () {
      expect(
        () => BlendingEngine.plan(
          destinationTankName: 'T-1',
          targetVolumeLiters: 1000,
          components: const [BlendComponentInput(name: 'A', ratioPercent: 50)],
        ),
        throwsA(
          isA<EngineException>().having((e) => e.code, 'code', 'ratio_sum'),
        ),
      );
      expect(
        () => BlendingEngine.plan(
          destinationTankName: 'T-1',
          targetVolumeLiters: 1000,
          components: const [
            BlendComponentInput(name: 'A', ratioPercent: 100, density15KgM3: 3),
          ],
        ),
        throwsA(
          isA<EngineException>().having(
            (e) => e.code,
            'code',
            'invalid_density',
          ),
        ),
      );
    });

    test('missing density: resulting density null, not guessed', () {
      final r = BlendingEngine.plan(
        destinationTankName: 'T-1',
        targetVolumeLiters: 1000,
        components: const [BlendComponentInput(name: 'A', ratioPercent: 100)],
      );
      expect(r.resultingDensity15KgM3, isNull);
    });
  });
}
