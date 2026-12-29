import 'package:flutter_test/flutter_test.dart';
import 'package:tank_calc/domain/engines/calibration_engine.dart';
import 'package:tank_calc/domain/engines/engine_exception.dart';

void main() {
  final table = CalibrationTable(const [
    CalibrationRow(dipMm: 0, volumeLiters: 0),
    CalibrationRow(dipMm: 1000, volumeLiters: 10000),
    CalibrationRow(dipMm: 2000, volumeLiters: 21000),
    CalibrationRow(dipMm: 3000, volumeLiters: 33000),
  ]);

  group('volumeAtDip', () {
    test('exact row returns row volume', () {
      expect(table.volumeAtDip(1000), 10000);
      expect(table.volumeAtDip(0), 0);
      expect(table.volumeAtDip(3000), 33000);
    });

    test('midpoint interpolates linearly', () {
      expect(table.volumeAtDip(500), 5000);
      expect(table.volumeAtDip(1500), 15500);
      expect(table.volumeAtDip(2500), 27000);
    });

    test('out of range throws instead of clamping', () {
      expect(() => table.volumeAtDip(-1), throwsA(isA<EngineException>()));
      expect(() => table.volumeAtDip(3001), throwsA(isA<EngineException>()));
    });

    test('NaN dip throws', () {
      expect(
        () => table.volumeAtDip(double.nan),
        throwsA(isA<EngineException>()),
      );
    });
  });

  group('dipAtVolume', () {
    test('inverse round-trips', () {
      for (final dip in [0.0, 250.0, 1000.0, 1750.0, 2999.0, 3000.0]) {
        final volume = table.volumeAtDip(dip);
        expect(table.dipAtVolume(volume), closeTo(dip, 1e-9));
      }
    });

    test('out of range volume throws', () {
      expect(() => table.dipAtVolume(33001), throwsA(isA<EngineException>()));
      expect(() => table.dipAtVolume(-5), throwsA(isA<EngineException>()));
    });
  });

  group('table validation', () {
    test('duplicate dip rejected', () {
      expect(
        () => CalibrationTable(const [
          CalibrationRow(dipMm: 0, volumeLiters: 0),
          CalibrationRow(dipMm: 1000, volumeLiters: 10000),
          CalibrationRow(dipMm: 1000, volumeLiters: 11000),
        ]),
        throwsA(isA<EngineException>()),
      );
    });

    test('unsorted rows rejected', () {
      expect(
        () => CalibrationTable(const [
          CalibrationRow(dipMm: 1000, volumeLiters: 10000),
          CalibrationRow(dipMm: 500, volumeLiters: 5000),
        ]),
        throwsA(isA<EngineException>()),
      );
    });

    test('non-increasing volume rejected', () {
      expect(
        () => CalibrationTable(const [
          CalibrationRow(dipMm: 0, volumeLiters: 0),
          CalibrationRow(dipMm: 1000, volumeLiters: 10000),
          CalibrationRow(dipMm: 2000, volumeLiters: 10000),
        ]),
        throwsA(isA<EngineException>()),
      );
    });

    test('edited middle row is reflected immediately (no stale cache)', () {
      final edited = CalibrationTable(const [
        CalibrationRow(dipMm: 0, volumeLiters: 0),
        CalibrationRow(dipMm: 1000, volumeLiters: 9500),
        CalibrationRow(dipMm: 2000, volumeLiters: 21000),
        CalibrationRow(dipMm: 3000, volumeLiters: 33000),
      ]);
      expect(edited.volumeAtDip(1000), 9500);
      expect(table.volumeAtDip(1000), 10000);
    });
  });
}
