import 'package:flutter/material.dart';
import 'package:local_inventory_assistant/core/theme/app_colors.dart';
import 'package:local_inventory_assistant/presentation/inventory/inventory_page.dart';
import 'package:local_inventory_assistant/presentation/costing/costing_page.dart';
import 'package:local_inventory_assistant/presentation/reports/reports_page.dart';

class MainDashboard extends StatefulWidget {
  const MainDashboard({Key? key}) : super(key: key);

  @override
  State<MainDashboard> createState() => _MainDashboardState();
}

class _MainDashboardState extends State<MainDashboard> {
  int _currentIndex = 0;
  bool _isSyncing = false;

  final List<Widget> _pages = [
    const InventoryPage(),
    const CostingPage(),
    const ReportsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventaris Lokal', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: Icon(_isSyncing ? Icons.sync : Icons.cloud_done),
            onPressed: () {
              setState(() => _isSyncing = !_isSyncing);
            },
            tooltip: 'Status Sinkronisasi',
          ),
          const IconButton(
            icon: Icon(Icons.wifi_off, color: AppColors.yellowOrange),
            onPressed: null,
            tooltip: 'Mode Offline Aktif',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Expanded(child: _pages[_currentIndex]),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
            color: AppColors.darkBlue.withOpacity(0.1),
            child: const Text(
              "Terakhir disinkronkan: 2 menit yang lalu",
              style: TextStyle(fontSize: 12, color: AppColors.darkBlue),
              textAlign: TextAlign.center,
            ),
          )
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: AppColors.orange,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.inventory_2), label: 'Stok'),
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: 'Costing'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Laporan'),
        ],
      ),
      floatingActionButton: _currentIndex == 0
          ? FloatingActionButton(
              onPressed: () {},
              child: const Icon(Icons.add, color: Colors.white),
            )
          : null,
    );
  }
}