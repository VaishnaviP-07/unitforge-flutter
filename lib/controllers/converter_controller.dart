import 'package:flutter/foundation.dart';
import '../data/unit_catalog.dart';
import '../models/conversion_record.dart';
import '../models/unit.dart';
import '../services/conversion_service.dart';
import '../utils/number_format.dart';

class ConverterController extends ChangeNotifier {
  UnitCategory category = UnitCategory.length;
  late Unit from = units.first;
  late Unit to = units[1];
  String input = '1';
  int precision = 6;
  final List<ConversionRecord> _history = [];
  List<ConversionRecord> get history => List.unmodifiable(_history);
  List<Unit> get units => UnitCatalog.units(category);

  String? get error {
    final validation = ConversionService.validate(input, category, from);
    if (validation != null) return validation;
    final n = double.tryParse(input.trim());
    if (n != null && !ConversionService.convert(n, from, to).isFinite) {
      return 'Result is outside the supported numeric range.';
    }
    return null;
  }

  double? get result {
    if (error != null) return null;
    final n = double.tryParse(input.trim());
    return n == null ? null : ConversionService.convert(n, from, to);
  }

  String get formattedResult => result == null
      ? '—'
      : NumberFormatUtil.display(result!, precision);

  void selectCategory(UnitCategory next) {
    if (next == category) return;
    category = next;
    from = units.first;
    to = units[1];
    input = '1';
    notifyListeners();
  }

  void changeInput(String value) {
    input = value;
    notifyListeners();
  }

  void changeFrom(Unit value) {
    from = value;
    notifyListeners();
  }

  void changeTo(Unit value) {
    to = value;
    notifyListeners();
  }

  void changePrecision(int value) {
    precision = value;
    notifyListeners();
  }

  void swap() {
    final oldResult = result;
    final previous = from;
    from = to;
    to = previous;
    if (oldResult != null) input = oldResult.toString();
    notifyListeners();
  }

  void reset() {
    from = units.first;
    to = units[1];
    input = '';
    notifyListeners();
  }

  void save() {
    final output = result;
    final n = double.tryParse(input.trim());
    if (output == null || n == null) return;
    _history.insert(0, ConversionRecord(
      category: category, from: from, to: to, input: n, output: output,
    ));
    if (_history.length > 30) _history.removeLast();
    notifyListeners();
  }

  void restore(ConversionRecord record) {
    category = record.category;
    from = record.from;
    to = record.to;
    input = record.input.toString();
    notifyListeners();
  }

  void clearHistory() {
    _history.clear();
    notifyListeners();
  }
}
