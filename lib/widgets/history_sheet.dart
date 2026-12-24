import 'package:flutter/material.dart';
import '../controllers/converter_controller.dart';
import '../theme/app_colors.dart';
import '../utils/number_format.dart';
import 'category_selector.dart';

class HistorySheet extends StatelessWidget {
  const HistorySheet({super.key, required this.controller});
  final ConverterController controller;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: controller,
    builder: (context, _) => SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(children: [
              const Expanded(child: Text('Saved conversions',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800))),
              TextButton(onPressed: controller.history.isEmpty ? null : controller.clearHistory,
                child: const Text('Clear all')),
            ]),
            const Align(alignment: Alignment.centerLeft, child: Text(
              'Up to 30 conversions in this session. Tap one to reuse it.',
              style: TextStyle(color: AppColors.muted))),
            const SizedBox(height: 12),
            if (controller.history.isEmpty)
              const Padding(padding: EdgeInsets.symmetric(vertical: 42),
                child: Column(children: [
                  Icon(Icons.bookmark_border_rounded, size: 36, color: AppColors.muted),
                  SizedBox(height: 12),
                  Text('No saved conversions yet.'),
                ]))
            else
              Flexible(child: ListView.separated(
                shrinkWrap: true,
                itemCount: controller.history.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final item = controller.history[index];
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(backgroundColor: AppColors.goldTint,
                      foregroundColor: AppColors.charcoal, child: Icon(categoryIcon(item.category))),
                    title: Text('${NumberFormatUtil.display(item.input, controller.precision)} ${item.from.symbol}'),
                    subtitle: Text('= ${NumberFormatUtil.display(item.output, controller.precision)} ${item.to.symbol}'),
                    trailing: const Icon(Icons.north_west_rounded, size: 18),
                    onTap: () {
                      controller.restore(item);
                      Navigator.pop(context);
                    },
                  );
                },
              )),
          ],
        ),
      ),
    ),
  );
}
