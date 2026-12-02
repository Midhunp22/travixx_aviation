
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travixx_aviation/core/theme/app_theme.dart';
import 'package:travixx_aviation/screens/home/home_screen.dart';

class TravixxApp extends StatelessWidget {
  const TravixxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TravixX Aviation',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
      home: const HomeScreen(),
    );
  }
}