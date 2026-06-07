import 'package:flutter/material.dart';
import 'package:local_inventory_assistant/core/theme/app_colors.dart';

class InventoryPage extends StatelessWidget {
  const InventoryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Cari barang...',
              prefixIcon: const Icon(Icons.search, color: AppColors.darkBlue),
              suffixIcon: IconButton(
                icon: const Icon(Icons.qr_code_scanner, color: AppColors.orange),
                onPressed: () {},
              ),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              filled: true,
              fillColor: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              children: [
                _buildStockItem('Kain Katun', 'Bahan Baku', '15 Meter', isLowStock: true),
                _buildStockItem('Kancing Baju', 'Aksesoris', '250 Pcs', isLowStock: false, hasConflict: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStockItem(String name, String category, String stock, {bool isLowStock = false, bool hasConflict = false}) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.darkBlue)),
        subtitle: Text('$category\nStock on hand: $stock'),
        isThreeLine: true,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (hasConflict) 
              const Icon(Icons.warning_amber_rounded, color: AppColors.deepOrange),
            if (isLowStock)
              const Icon(Icons.notifications_active, color: AppColors.yellowOrange),
            IconButton(icon: const Icon(Icons.history, color: Colors.grey), onPressed: () {}),
            IconButton(icon: const Icon(Icons.edit, color: AppColors.darkBlue), onPressed: () {}),
          ],
        ),
      ),
    );
  }
}