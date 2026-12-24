import 'package:flutter_test/flutter_test.dart';
import 'package:unit_forge/data/unit_catalog.dart';
import 'package:unit_forge/models/unit.dart';
import 'package:unit_forge/services/conversion_service.dart';
import 'package:unit_forge/utils/number_format.dart';

void main() {
  Unit unit(UnitCategory cat, String id) => UnitCatalog.units(cat).firstWhere((u) => u.id == id);
  double convert(UnitCategory cat, String from, String to, double value) =>
    ConversionService.convert(value, unit(cat, from), unit(cat, to));

  test('length conversions', () {
    expect(convert(UnitCategory.length, 'km', 'm', 1), 1000);
    expect(convert(UnitCategory.length, 'in', 'cm', 1), closeTo(2.54, 1e-10));
    expect(convert(UnitCategory.length, 'mi', 'km', 1), closeTo(1.609344, 1e-10));
  });
  test('weight conversions', () {
    expect(convert(UnitCategory.weight, 'kg', 'g', 2), 2000);
    expect(convert(UnitCategory.weight, 'lb', 'kg', 1), closeTo(0.45359237, 1e-10));
  });
  test('affine temperature conversions', () {
    expect(convert(UnitCategory.temperature, 'c', 'f', 100), closeTo(212, 1e-9));
    expect(convert(UnitCategory.temperature, 'f', 'c', 32), closeTo(0, 1e-9));
    expect(convert(UnitCategory.temperature, 'c', 'k', 0), closeTo(273.15, 1e-9));
    expect(convert(UnitCategory.temperature, 'f', 'k', -459.67), closeTo(0, 1e-9));
  });
  test('speed conversions', () {
    expect(convert(UnitCategory.speed, 'kmh', 'ms', 36), closeTo(10, 1e-9));
    expect(convert(UnitCategory.speed, 'kn', 'kmh', 1), closeTo(1.852, 1e-9));
  });
  test('every pair round trips', () {
    for (final category in UnitCategory.values) {
      for (final a in UnitCatalog.units(category)) {
        for (final b in UnitCatalog.units(category)) {
          final value = ConversionService.convert(123.45, a, b);
          expect(ConversionService.convert(value, b, a), closeTo(123.45, 1e-8));
        }
      }
    }
  });
  test('invalid input and below absolute zero', () {
    final metre = unit(UnitCategory.length, 'm');
    expect(ConversionService.validate('NaN', UnitCategory.length, metre), isNotNull);
    expect(ConversionService.validate('-1', UnitCategory.length, metre), isNotNull);
    expect(ConversionService.validate('', UnitCategory.length, metre), isNull);
    expect(ConversionService.validate('-1', UnitCategory.temperature, unit(UnitCategory.temperature, 'k')), isNotNull);
    expect(ConversionService.validate('-273.15', UnitCategory.temperature, unit(UnitCategory.temperature, 'c')), isNull);
  });
  test('formatting', () {
    expect(NumberFormatUtil.display(1.2300, 6), '1.23');
    expect(NumberFormatUtil.display(0, 6), '0');
    expect(NumberFormatUtil.display(1e-12, 6), contains('e'));
  });
}
