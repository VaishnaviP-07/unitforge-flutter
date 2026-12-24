import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../controllers/converter_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/category_selector.dart';
import '../widgets/conversion_panel.dart';
import '../widgets/history_sheet.dart';
import '../widgets/precision_panel.dart';
import '../widgets/result_card.dart';

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  final controller = ConverterController();
  late final textController = TextEditingController(text: controller.input);

  @override
  void initState() {
    super.initState();
    controller.addListener(_syncInput);
  }

  void _syncInput() {
    if (textController.text != controller.input) {
      textController.value = TextEditingValue(text: controller.input,
        selection: TextSelection.collapsed(offset: controller.input.length));
    }
  }

  @override
  void dispose() {
    controller.removeListener(_syncInput);
    controller.dispose();
    textController.dispose();
    super.dispose();
  }

  void _notify(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _copy() async {
    if (controller.result == null) return;
    try {
      await Clipboard.setData(ClipboardData(text: '${controller.formattedResult} ${controller.to.symbol}'));
      if (mounted) _notify('Result copied to clipboard.');
    } catch (_) {
      if (mounted) _notify('Clipboard unavailable on this device.');
    }
  }

  void _save() {
    controller.save();
    _notify('Conversion saved to session history.');
  }

  void _showHistory() {
    FocusScope.of(context).unfocus();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.8, maxWidth: 680),
      builder: (_) => HistorySheet(controller: controller),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      backgroundColor: AppColors.charcoal,
      foregroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      toolbarHeight: 70,
      titleSpacing: 20,
      title: Row(children: [
        Container(
          width: 39, height: 39,
          decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(12)),
          child: const Icon(Icons.sync_alt_rounded, color: AppColors.charcoal),
        ),
        const SizedBox(width: 10),
        const Expanded(child: Text('UnitForge', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800,
          letterSpacing: -0.8))),
      ]),
      actions: [
        IconButton(onPressed: _showHistory, tooltip: 'Saved conversions', icon: const Icon(Icons.history_rounded)),
        const SizedBox(width: 9),
      ],
    ),
    body: SafeArea(
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, _) => SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 900),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      const Expanded(child: Text('Unit converter',
                        style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, letterSpacing: -1))),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                        decoration: BoxDecoration(color: AppColors.goldTint, borderRadius: BorderRadius.circular(20)),
                        child: const Row(mainAxisSize: MainAxisSize.min, children: [
                          Icon(Icons.wifi_off_rounded, size: 14, color: AppColors.charcoal),
                          SizedBox(width: 5),
                          Text('Offline', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                        ]),
                      ),
                    ]),
                    const SizedBox(height: 7),
                    const Text('Choose a measurement to get started.', style: TextStyle(color: AppColors.muted)),
                    const SizedBox(height: 18),
                    CategorySelector(selected: controller.category, onChanged: controller.selectCategory),
                    const SizedBox(height: 18),
                    LayoutBuilder(builder: (context, constraints) {
                      final panel = ConversionPanel(controller: controller, textController: textController);
                      final results = Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ResultCard(result: controller.formattedResult, symbol: controller.to.symbol,
                            enabled: controller.result != null, onCopy: _copy, onSave: _save),
                          const SizedBox(height: 14),
                          PrecisionPanel(controller: controller),
                        ],
                      );
                      if (constraints.maxWidth >= 700) {
                        return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Expanded(flex: 6, child: panel),
                          const SizedBox(width: 18),
                          Expanded(flex: 5, child: results),
                        ]);
                      }
                      return Column(children: [panel, const SizedBox(height: 16), results]);
                    }),
                    const SizedBox(height: 18),
                    const Row(children: [
                      Icon(Icons.info_outline_rounded, size: 17, color: AppColors.muted),
                      SizedBox(width: 8),
                      Expanded(child: Text('Calculations use unrounded values. Only the displayed result is rounded.',
                        style: TextStyle(color: AppColors.muted, fontSize: 12))),
                    ]),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
