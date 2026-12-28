/// A unit, described by how it maps to its measure's base unit:
/// `base = value * factor + offset`.
class Unit {
  const Unit(this.name, this.symbol, this.factor, [this.offset = 0]);

  final String name;
  final String symbol;
  final double factor;
  final double offset;

  double toBase(double value) => value * factor + offset;
  double fromBase(double base) => (base - offset) / factor;
}

/// A group of units that can be converted into each other.
enum Measure {
  length('Length', [
    Unit('Metres', 'm', 1),
    Unit('Centimetres', 'cm', 0.01),
    Unit('Kilometres', 'km', 1000),
    Unit('Feet', 'ft', 0.3048),
    Unit('Inches', 'in', 0.0254),
  ]),
  temperature('Temperature', [
    Unit('Celsius', '°C', 1),
    Unit('Fahrenheit', '°F', 5 / 9, -160 / 9),
    Unit('Kelvin', 'K', 1, -273.15),
  ], lowest: -273.15),
  weight('Weight', [
    Unit('Kilograms', 'kg', 1),
    Unit('Grams', 'g', 0.001),
    Unit('Pounds', 'lb', 0.45359237),
    Unit('Ounces', 'oz', 0.028349523125),
  ]),
  data('Data', [
    Unit('Megabytes', 'MB', 1),
    Unit('Kilobytes', 'KB', 0.001),
    Unit('Gigabytes', 'GB', 1000),
    Unit('Terabytes', 'TB', 1000000),
  ]);

  const Measure(this.label, this.units, {this.lowest = 0});

  final String label;
  final List<Unit> units;

  /// Smallest amount that makes sense, in the base unit.
  final double lowest;

  /// Explains what is wrong with [input], or returns null if it is usable.
  String? validate(String input, Unit unit) {
    if (input.trim().isEmpty) return 'Type an amount to convert';
    final value = double.tryParse(input.trim());
    if (value == null || !value.isFinite) return 'Use numbers only, e.g. 12.5';
    // The tolerance lets exactly -459.67 °F through despite rounding.
    if (unit.toBase(value) < lowest - 1e-9) {
      return this == temperature
          ? 'Nothing is colder than absolute zero (-273.15 °C)'
          : '$label cannot be negative';
    }
    return null;
  }
}

double convert(double value, {required Unit from, required Unit to}) =>
    identical(from, to) ? value : to.fromBase(from.toBase(value));

/// Trims a result to a readable length, e.g. 98.60000000000001 -> "98.6".
String formatAmount(double value) {
  final size = value.abs();
  if (size < 1e-9) return '0';
  if (size >= 1e12 || size < 1e-6) return value.toStringAsExponential(4);
  final text = size < 1
      ? value.toStringAsPrecision(6)
      : value.toStringAsFixed(4);
  return text.contains('.') ? text.replaceFirst(RegExp(r'\.?0+$'), '') : text;
}
