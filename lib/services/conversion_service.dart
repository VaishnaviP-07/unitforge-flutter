import '../models/unit.dart';

abstract final class ConversionService {
  static double convert(double value, Unit from, Unit to) {
    if (from.id == to.id) return value;
    // Preserve exact absolute-zero boundaries despite binary floating point.
    final floor = _absoluteZero(from);
    final base = floor != null && value == floor ? -273.15 : from.toBase(value);
    final targetFloor = _absoluteZero(to);
    if (base == -273.15 && targetFloor != null) return targetFloor;
    return to.fromBase(base);
  }

  static double? _absoluteZero(Unit unit) => switch (unit.id) {
    'c' => -273.15,
    'f' => -459.67,
    'k' => 0,
    _ => null,
  };

  static String? validate(String input, UnitCategory category, Unit from) {
    if (input.trim().isEmpty) return null;
    final number = double.tryParse(input.trim());
    if (number == null || !number.isFinite) return 'Enter a valid finite number.';
    if (category != UnitCategory.temperature && number < 0) {
      return 'Enter zero or a positive value.';
    }
    final floor = _absoluteZero(from);
    if (category == UnitCategory.temperature && floor != null && number < floor) {
      return 'Temperature cannot be below absolute zero.';
    }
    return null;
  }
}
