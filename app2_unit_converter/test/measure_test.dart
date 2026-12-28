import 'package:app2_unit_converter/models/measure.dart';
import 'package:flutter_test/flutter_test.dart';

Unit unit(String symbol) => Measure.values
    .expand((measure) => measure.units)
    .firstWhere((unit) => unit.symbol == symbol);

void main() {
  const cases = [
    (1.0, 'm', 'cm', 100.0),
    (1.0, 'ft', 'cm', 30.48),
    (12.0, 'in', 'ft', 1.0),
    (100.0, '°C', '°F', 212.0),
    (-40.0, '°F', '°C', -40.0),
    (0.0, '°C', 'K', 273.15),
    (1.0, 'kg', 'lb', 2.2046226),
    (16.0, 'oz', 'lb', 1.0),
    (1.5, 'GB', 'MB', 1500.0),
  ];
  for (final (value, from, to, expected) in cases) {
    test('$value $from is $expected $to', () {
      final result = convert(value, from: unit(from), to: unit(to));
      expect(result, closeTo(expected, 1e-6));
    });
  }

  test('rejects empty, non-numeric and impossible amounts', () {
    for (final bad in ['', '  ', 'abc', '1.2.3', 'NaN', 'Infinity', '-1']) {
      expect(Measure.length.validate(bad, unit('m')), isNotNull, reason: bad);
    }
    expect(Measure.temperature.validate('-274', unit('°C')), isNotNull);
    expect(Measure.temperature.validate('-1', unit('K')), isNotNull);
  });

  test('accepts zero and sensible negative temperatures', () {
    expect(Measure.weight.validate('0', unit('kg')), isNull);
    expect(Measure.temperature.validate('-40', unit('°F')), isNull);
    expect(Measure.temperature.validate('-459.67', unit('°F')), isNull);
  });

  test('formats results without rounding noise', () {
    expect(formatAmount(98.60000000000001), '98.6');
    expect(formatAmount(1500), '1500');
    expect(formatAmount(0), '0');
    expect(formatAmount(0.000123), '0.000123');
    expect(formatAmount(5e13), '5.0000e+13');
  });
}
