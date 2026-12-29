import 'package:flutter_test/flutter_test.dart';
import 'package:tank_calc/domain/engines/calibration_csv.dart';
import 'package:tank_calc/domain/engines/engine_exception.dart';

void main() {
  test('parses header + quoted thousands', () {
    final rows = CalibrationCsv.parse(
      'dip_mm,volume_litres\n0,0\n1000,"102,400"\n2000,"204,900"',
    );
    expect(rows.length, 3);
    expect(rows[1].volumeLiters, 102400);
  });

  test('parses unquoted thousands in volume', () {
    final rows = CalibrationCsv.parse('0,0\n1000,102,400');
    expect(rows[1].dipMm, 1000);
    expect(rows[1].volumeLiters, 102400);
  });

  test('parses semicolon + decimal comma', () {
    final rows = CalibrationCsv.parse('0;0\n1000;102400,5');
    expect(rows[1].volumeLiters, 102400.5);
  });

  test('bad row reported with line number, not zeroed', () {
    expect(
      () => CalibrationCsv.parse('0,0\n1000,abc\n2000,204900'),
      throwsA(
        isA<EngineException>().having(
          (e) => e.message,
          'message',
          contains('Line 2'),
        ),
      ),
    );
  });

  test('duplicate dip rejected', () {
    expect(
      () => CalibrationCsv.parse('0,0\n1000,10\n1000,20'),
      throwsA(isA<EngineException>()),
    );
  });
}
