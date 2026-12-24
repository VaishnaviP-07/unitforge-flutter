import 'package:flutter/material.dart';
import '../controllers/converter_controller.dart';
import '../theme/app_colors.dart';
import 'unit_picker.dart';

class ConversionPanel extends StatelessWidget {
  const ConversionPanel({super.key, required this.controller, required this.textController});
  final ConverterController controller;
  final TextEditingController textController;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22),
      border: Border.all(color: AppColors.line)),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          const Expanded(child: Text('Convert units', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800))),
          TextButton.icon(
            onPressed: controller.reset,
            icon: const Icon(Icons.restart_alt_rounded, size: 19),
            label: const Text('Reset'),
          ),
        ]),
        const SizedBox(height: 10),
        TextField(
          controller: textController,
          onChanged: controller.changeInput,
          keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
          textInputAction: TextInputAction.done,
          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
          decoration: InputDecoration(
            labelText: 'Input value',
            hintText: '0',
            errorText: controller.error,
            errorMaxLines: 3,
            suffixText: controller.from.symbol,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 7,
          runSpacing: 4,
          children: ['1', '10', '100', '1000'].map((number) => ActionChip(
            visualDensity: VisualDensity.compact,
            backgroundColor: AppColors.paper,
            label: Text(number),
            onPressed: () => controller.changeInput(number),
          )).toList(),
        ),
        const SizedBox(height: 15),
        UnitPicker(label: 'From', value: controller.from, units: controller.units,
          onChanged: controller.changeFrom),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Center(child: OutlinedButton.icon(
            onPressed: controller.swap,
            icon: const Icon(Icons.swap_vert_rounded),
            label: const Text('Swap units'),
            style: OutlinedButton.styleFrom(
              backgroundColor: AppColors.goldTint,
              foregroundColor: AppColors.charcoal,
              side: const BorderSide(color: AppColors.gold),
              shape: const StadiumBorder(),
            ),
          )),
        ),
        UnitPicker(label: 'To', value: controller.to, units: controller.units,
          onChanged: controller.changeTo),
      ],
    ),
  );
}
