import 'package:flutter/material.dart';
import 'package:local_inventory_assistant/core/theme/app_colors.dart';

class ReportsPage extends StatefulWidget {
  const ReportsPage({Key? key}) : super(key: key);

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  bool _isAssetVisible = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            color: AppColors.darkBlue,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total Nilai Aset', style: TextStyle(color: Colors.white70, fontSize: 16)),
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(_isAssetVisible ? Icons.visibility : Icons.visibility_off, color: Colors.white),
                            onPressed: () {
                              setState(() => _isAssetVisible = !_isAssetVisible);
                            },
                          ),
                          const IconButton(icon: Icon(Icons.download, color: Colors.white), onPressed: null),
                        ],
                      )
                    ],
                  ),
                  Text(
                    _isAssetVisible ? 'Rp 150.000.000' : 'Rp •••••••••',
                    style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text('Analisis Produk & Bahan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.darkBlue)),
          const SizedBox(height: 16),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.pie_chart, size: 80, color: AppColors.orange),
                    SizedBox(height: 16),
                    Text('[Area Rendering Chart]'),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}