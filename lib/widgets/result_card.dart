import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class ResultCard extends StatelessWidget {
  const ResultCard({super.key, required this.result, required this.symbol,
    required this.enabled, required this.onCopy, required this.onSave});
  final String result;
  final String symbol;
  final bool enabled;
  final VoidCallback onCopy;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: AppColors.charcoal,
      borderRadius: BorderRadius.circular(22),
      boxShadow: const [BoxShadow(color: Color(0x172D3436), blurRadius: 18, offset: Offset(0, 8))],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('CONVERTED VALUE', style: TextStyle(color: AppColors.softGrey,
          fontSize: 11, letterSpacing: 1.7, fontWeight: FontWeight.w700)),
        const SizedBox(height: 10),
        Semantics(
          liveRegion: true,
          label: 'Converted value $result $symbol',
          child: ExcludeSemantics(child: Text(result, softWrap: true, style: const TextStyle(
            color: Colors.white, fontSize: 42, fontWeight: FontWeight.w800,
            letterSpacing: -1.4, height: 1.13))),
        ),
        const SizedBox(height: 4),
        Text(symbol, style: const TextStyle(color: AppColors.gold, fontSize: 20, fontWeight: FontWeight.w700)),
        const SizedBox(height: 16),
        const Divider(color: Color(0xFF526063), height: 1),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(child: FilledButton.icon(
            onPressed: enabled ? onCopy : null,
            style: FilledButton.styleFrom(backgroundColor: AppColors.gold,
              foregroundColor: AppColors.charcoal, disabledBackgroundColor: const Color(0xFF596264),
              disabledForegroundColor: AppColors.softGrey),
            icon: const Icon(Icons.copy_rounded, size: 18),
            label: const Text('Copy'),
          )),
          const SizedBox(width: 10),
          Expanded(child: OutlinedButton.icon(
            onPressed: enabled ? onSave : null,
            style: OutlinedButton.styleFrom(foregroundColor: Colors.white,
              disabledForegroundColor: AppColors.softGrey,
              side: const BorderSide(color: Color(0xFF718083)),
              minimumSize: const Size(48, 52),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
            icon: const Icon(Icons.bookmark_add_outlined, size: 19),
            label: const Text('Save'),
          )),
        ]),
      ],
    ),
  );
}
