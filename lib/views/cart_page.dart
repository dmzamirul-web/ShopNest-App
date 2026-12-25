import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopnest/routes/routes/app_routes.dart';
import '../utils/app_colors.dart';
import '../utils/custom_button.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {'title': 'Air Runner', 'price': '\$89', 'icon': Icons.directions_run, 'color': AppColors.primary},
      {'title': 'Studio Beat', 'price': '\$129', 'icon': Icons.headphones, 'color': Colors.indigo},
      {'title': 'Pulse Watch', 'price': '\$149', 'icon': Icons.watch, 'color': Colors.black87},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('My Cart (3)'), backgroundColor: Colors.transparent, elevation: 0),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = items[index];
                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: (item['color'] as Color).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(item['icon'] as IconData, color: item['color'] as Color),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item['title'] as String, style: const TextStyle(fontWeight: FontWeight.w600)),
                            const SizedBox(height: 4),
                            Text(item['price'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                      const Text('x1', style: TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: Column(
              children: [
                const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Subtotal'), Text('\$367.00')]),
                const SizedBox(height: 6),
                const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Delivery'), Text('\$5.00')]),
                const Divider(height: 20),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text('\$372.00', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ],
                ),
                const SizedBox(height: 16),
                CustomButton(
                  text: 'Checkout',
                  onPressed: () => Get.toNamed(AppRoutes.checkout),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
