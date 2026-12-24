import 'unit.dart';

class ConversionRecord {
  const ConversionRecord({
    required this.category,
    required this.from,
    required this.to,
    required this.input,
    required this.output,
  });
  final UnitCategory category;
  final Unit from;
  final Unit to;
  final double input;
  final double output;
}
