import 'package:flutter/material.dart';
import '../controllers/converter_controller.dart';
import '../theme/app_colors.dart';

class PrecisionPanel extends StatelessWidget {
  const PrecisionPanel({super.key, required this.controller});
  final ConverterController controller;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    decoration: BoxDecoration(color: AppColors.softGrey, borderRadius: BorderRadius.circular(16)),
    child: Row(children: [
      const Icon(Icons.tune_rounded, color: AppColors.charcoal, size: 22),
      const SizedBox(width: 12),
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Result precision', style: TextStyle(fontWeight: FontWeight.w800)),
        Text('Maximum decimal places', style: TextStyle(fontSize: 12, color: AppColors.muted)),
      ])),
      DropdownButton<int>(
        value: controller.precision,
        underline: const SizedBox.shrink(),
        items: [2, 4, 6, 8, 10].map((p) => DropdownMenuItem(value: p, child: Text('$p'))).toList(),
        onChanged: (p) { if (p != null) controller.changePrecision(p); },
      ),
    ]),
  );
}
