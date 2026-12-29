import 'package:flutter_test/flutter_test.dart';
import 'package:tank_calc/domain/engines/engine_exception.dart';
import 'package:tank_calc/domain/engines/vcf_engine.dart';

void main() {
  group('VcfEngine.calculate', () {
    test('known value: gasoline 745 kg/m3 at 30 C', () {
      // alpha = 346.4228/745^2 + 0.4388/745 = 0.00121315
      // VCF = exp(-alpha*15*(1+0.8*alpha*15)) = 0.981707 -> 0.9817
      final result = VcfEngine.calculate(density15: 745, observedTempC: 30);
      expect(result.vcf, 0.9817);
      expect(result.bandName, contains('Gasoline'));
    });

    test('known value: diesel 850 kg/m3 at 30 C', () {
      final result = VcfEngine.calculate(density15: 850, observedTempC: 30);
      expect(result.vcf, 0.9875);
      expect(result.bandName, contains('Fuel Oil'));
    });

    test('VCF at 15 C is exactly 1', () {
      final result = VcfEngine.calculate(density15: 745, observedTempC: 15);
      expect(result.vcf, 1.0);
    });

    test('kg/L density input is normalized', () {
      final a = VcfEngine.calculate(density15: 0.745, observedTempC: 30);
      final b = VcfEngine.calculate(density15: 745, observedTempC: 30);
      expect(a.vcf, b.vcf);
    });

    test('invalid density throws, never defaults to 750', () {
      for (final bad in [0.0, -745.0, double.nan, 3.0, 75.0]) {
        expect(
          () => VcfEngine.calculate(density15: bad, observedTempC: 30),
          throwsA(isA<EngineException>()),
          reason: 'density: $bad',
        );
      }
    });

    test('density outside table range throws (no first-band fallback)', () {
      expect(
        () => VcfEngine.calculate(density15: 1200, observedTempC: 30),
        throwsA(isA<EngineException>()),
      );
      expect(
        () => VcfEngine.calculate(density15: 600, observedTempC: 30),
        throwsA(isA<EngineException>()),
      );
    });

    test('invalid temperature throws', () {
      for (final bad in [double.nan, double.infinity, -100.0, 500.0]) {
        expect(
          () => VcfEngine.calculate(density15: 745, observedTempC: bad),
          throwsA(isA<EngineException>()),
          reason: 'temp: $bad',
        );
      }
    });
  });

  group('volume correction', () {
    test('volumeAt30 at 30 C returns observed volume', () {
      final v = VcfEngine.volumeAt30(
        observedVolume: 100000,
        density15: 745,
        observedTempC: 30,
      );
      expect(v, closeTo(100000, 1e-6));
    });

    test('hotter product shrinks when corrected to 30 C', () {
      final v = VcfEngine.volumeAt30(
        observedVolume: 100000,
        density15: 745,
        observedTempC: 40,
      );
      expect(v, lessThan(100000));
      expect(v, greaterThan(98000));
    });

    test('density 15->30->15 round-trips', () {
      final rho30 = VcfEngine.density15To30(745);
      expect(rho30, lessThan(745));
      expect(VcfEngine.density30To15(rho30), closeTo(745, 1e-6));
    });
  });
}
