import '../models/unit.dart';

abstract final class UnitCatalog {
  static const Map<UnitCategory, List<Unit>> byCategory = {
    UnitCategory.length: [
      Unit('m', 'Metre', 'm', 1),
      Unit('km', 'Kilometre', 'km', 1000),
      Unit('cm', 'Centimetre', 'cm', 0.01),
      Unit('mm', 'Millimetre', 'mm', 0.001),
      Unit('mi', 'Mile', 'mi', 1609.344),
      Unit('yd', 'Yard', 'yd', 0.9144),
      Unit('ft', 'Foot', 'ft', 0.3048),
      Unit('in', 'Inch', 'in', 0.0254),
      Unit('nmi', 'Nautical mile', 'nmi', 1852),
    ],
    UnitCategory.weight: [
      Unit('kg', 'Kilogram', 'kg', 1),
      Unit('g', 'Gram', 'g', 0.001),
      Unit('mg', 'Milligram', 'mg', 0.000001),
      Unit('lb', 'Pound', 'lb', 0.45359237),
      Unit('oz', 'Ounce', 'oz', 0.028349523125),
      Unit('t', 'Metric tonne', 't', 1000),
      Unit('st', 'Stone', 'st', 6.35029318),
    ],
    UnitCategory.temperature: [
      Unit('c', 'Celsius', '°C', 1),
      Unit('f', 'Fahrenheit', '°F', 5 / 9, -32 * 5 / 9),
      Unit('k', 'Kelvin', 'K', 1, -273.15),
    ],
    UnitCategory.speed: [
      Unit('kmh', 'Kilometres / hour', 'km/h', 1 / 3.6),
      Unit('mph', 'Miles / hour', 'mph', 0.44704),
      Unit('ms', 'Metres / second', 'm/s', 1),
      Unit('fts', 'Feet / second', 'ft/s', 0.3048),
      Unit('kn', 'Knot', 'kn', 1852 / 3600),
      Unit('cms', 'Centimetres / second', 'cm/s', 0.01),
    ],
  };

  static List<Unit> units(UnitCategory category) => byCategory[category]!;
}
