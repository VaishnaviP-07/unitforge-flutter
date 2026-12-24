import 'package:flutter/material.dart';
import 'screens/converter_screen.dart';
import 'theme/app_theme.dart';

class UnitForgeApp extends StatelessWidget {
  const UnitForgeApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'UnitForge',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const ConverterScreen(),
      );
}
