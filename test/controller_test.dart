import 'package:flutter_test/flutter_test.dart';
import 'package:unit_forge/controllers/converter_controller.dart';
import 'package:unit_forge/models/unit.dart';

void main() {
  test('live conversion, swap, reset, history and category switching', () {
    final c = ConverterController();
    addTearDown(c.dispose);
    c.changeInput('2000');
    expect(c.result, 2);
    c.save();
    expect(c.history.length, 1);
    c.swap();
    expect(c.from.id, 'km');
    expect(c.to.id, 'm');
    expect(c.result, 2000);
    c.selectCategory(UnitCategory.temperature);
    c.changeInput('100');
    expect(c.result, closeTo(212, 1e-8));
    c.restore(c.history.first);
    expect(c.category, UnitCategory.length);
    expect(c.result, 2);
    c.reset();
    expect(c.result, isNull);
    c.clearHistory();
    expect(c.history, isEmpty);
  });
}
