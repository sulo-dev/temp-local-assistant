import 'package:flutter/material.dart';
import 'package:local_inventory_assistant/core/theme/app_colors.dart';

class CostingPage extends StatefulWidget {
  const CostingPage({Key? key}) : super(key: key);

  @override
  State<CostingPage> createState() => _CostingPageState();
}

class _CostingPageState extends State<CostingPage> {
  double _marginSlider = 30.0;

  @override
  Widget build(BuildContext context) {
    double hpp = 25000;
    double hargaJual = hpp + (hpp * (_marginSlider / 100));

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Kemeja Polos', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.darkBlue)),
                      Row(
                        children: [
                          IconButton(icon: const Icon(Icons.science, color: AppColors.orange), onPressed: () {}),
                          IconButton(icon: const Icon(Icons.electric_bolt, color: AppColors.yellowOrange), onPressed: () {}),
                        ],
                      )
                    ],
                  ),
                  const Divider(),
                  const Text('Komposisi:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const Text('• Kain - 2 meter\n• Benang - 1 roll'),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Text('HPP: Rp 25.000', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      IconButton(icon: const Icon(Icons.info_outline, color: AppColors.darkBlue, size: 20), onPressed: () {})
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.trending_up, color: AppColors.deepOrange),
                      const SizedBox(width: 8),
                      Text('Margin Keuntungan: ${_marginSlider.toInt()}%'),
                    ],
                  ),
                  Slider(
                    value: _marginSlider,
                    min: 0,
                    max: 100,
                    divisions: 20,
                    label: '${_marginSlider.toInt()}%',
                    onChanged: (val) {
                      setState(() => _marginSlider = val);
                    },
                  ),
                  Text(
                    'Rekomendasi Harga Jual: Rp ${hargaJual.toStringAsFixed(0)}',
                    style: const TextStyle(fontSize: 16, color: AppColors.deepOrange, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}