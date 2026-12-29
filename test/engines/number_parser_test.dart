import 'package:flutter_test/flutter_test.dart';
import 'package:tank_calc/domain/engines/engine_exception.dart';
import 'package:tank_calc/domain/engines/number_parser.dart';

void main() {
  group('NumberParser', () {
    test('thousands comma is not a decimal point (old 1000x bug)', () {
      expect(NumberParser.parse('12,500'), 12500);
      expect(NumberParser.parse('1,234,567'), 1234567);
    });

    test('grouped with decimal part', () {
      expect(NumberParser.parse('12,500.75'), 12500.75);
      expect(NumberParser.parse('1.234,56'), 1234.56);
    });

    test('decimal comma when not a thousands group', () {
      expect(NumberParser.parse('12,5'), 12.5);
      expect(NumberParser.parse('0,745'), 0.745);
    });

    test('plain and scientific numbers', () {
      expect(NumberParser.parse('745'), 745);
      expect(NumberParser.parse('0.745'), 0.745);
      expect(NumberParser.parse('-3.5'), -3.5);
      expect(NumberParser.parse('1e-3'), 0.001);
      expect(NumberParser.parse(' 12 500 '), 12500);
    });

    test('rejects NaN, Infinity and junk', () {
      for (final bad in [
        'NaN',
        'Infinity',
        '-Infinity',
        '',
        'abc',
        '12a',
        '1,23,456',
        '--5',
      ]) {
        expect(
          () => NumberParser.parse(bad),
          throwsA(isA<EngineException>()),
          reason: 'input: "$bad"',
        );
      }
    });
  });
}
