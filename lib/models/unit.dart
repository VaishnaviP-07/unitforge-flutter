enum UnitCategory {
  length('Length'),
  weight('Weight'),
  temperature('Temperature'),
  speed('Speed');

  const UnitCategory(this.label);
  final String label;
}

/// Maps a value to the category's base unit: value * scale + offset.
class Unit {
  const Unit(this.id, this.name, this.symbol, this.scale, [this.offset = 0]);

  final String id;
  final String name;
  final String symbol;
  final double scale;
  final double offset;

  double toBase(double value) => value * scale + offset;
  double fromBase(double value) => (value - offset) / scale;
}
