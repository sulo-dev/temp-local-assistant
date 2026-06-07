import 'package:flutter/material.dart';
import 'package:local_inventory_assistant/core/theme/app_colors.dart';
import 'package:local_inventory_assistant/presentation/dashboard/main_dashboard.dart';

void main() {
  runApp(const InventoryApp());
}

class InventoryApp extends StatelessWidget {
  const InventoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Local-First Inventory',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.darkBlue,
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.darkBlue,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: AppColors.deepOrange,
        ),
        sliderTheme: const SliderThemeData(
          activeTrackColor: AppColors.orange,
          thumbColor: AppColors.deepOrange,
        ),
      ),
      home: const MainDashboard(),
    );
  }
}