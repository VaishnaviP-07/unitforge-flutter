import 'package:flutter/material.dart';
import '../models/unit.dart';
import '../theme/app_colors.dart';

IconData categoryIcon(UnitCategory category) => switch (category) {
  UnitCategory.length => Icons.straighten_rounded,
  UnitCategory.weight => Icons.scale_rounded,
  UnitCategory.temperature => Icons.thermostat_rounded,
  UnitCategory.speed => Icons.speed_rounded,
};

class CategorySelector extends StatelessWidget {
  const CategorySelector({super.key, required this.selected, required this.onChanged});
  final UnitCategory selected;
  final ValueChanged<UnitCategory> onChanged;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final columns = constraints.maxWidth >= 560 ? 4 : 2;
      final width = (constraints.maxWidth - (columns - 1) * 10) / columns;
      return Wrap(
        spacing: 10,
        runSpacing: 10,
        children: UnitCategory.values.map((category) {
          final active = selected == category;
          return SizedBox(
            width: width,
            child: Semantics(
              selected: active,
              button: true,
              child: Material(
                color: active ? AppColors.charcoal : Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: active ? AppColors.charcoal : AppColors.line),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => onChanged(category),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
                    child: Row(
                      children: [
                        Icon(categoryIcon(category), color: active ? AppColors.gold : AppColors.muted),
                        const SizedBox(width: 8),
                        Expanded(child: Text(category.label, style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: active ? Colors.white : AppColors.charcoal,
                        ))),
                        if (active) const Icon(Icons.check_circle, size: 15, color: AppColors.gold),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      );
    },
  );
}
