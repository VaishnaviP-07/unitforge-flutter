import 'package:flutter/material.dart';
import '../models/unit.dart';

class UnitPicker extends StatelessWidget {
  const UnitPicker({super.key, required this.label, required this.value,
    required this.units, required this.onChanged});
  final String label;
  final Unit value;
  final List<Unit> units;
  final ValueChanged<Unit> onChanged;

  @override
  Widget build(BuildContext context) => DropdownButtonFormField<Unit>(
    key: ValueKey('$label-${value.id}'),
    initialValue: value,
    isExpanded: true,
    decoration: InputDecoration(labelText: label),
    icon: const Icon(Icons.keyboard_arrow_down_rounded),
    items: units.map((unit) => DropdownMenuItem(
      value: unit,
      child: Text('${unit.name} (${unit.symbol})', overflow: TextOverflow.ellipsis),
    )).toList(),
    onChanged: (unit) { if (unit != null) onChanged(unit); },
  );
}
