import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopnest/routes/routes/app_routes.dart';
import '../utils/app_colors.dart';
import '../utils/custom_button.dart';

class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final sizes = ['38', '39', '40', '41', '42'];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(onPressed: () => Get.back(), icon: const Icon(Icons.arrow_back_ios_new)),
                  IconButton(onPressed: () => Get.toNamed(AppRoutes.wishlist), icon: const Icon(Icons.favorite_border)),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 220,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(Icons.directions_run, size: 120, color: AppColors.primary),
                    ),
                    const SizedBox(height: 20),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Air Runner', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                        Text('\$89', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primary)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 18),
                        SizedBox(width: 4),
                        Text('4.8 (243 reviews)', style: TextStyle(color: AppColors.textGrey)),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text('Select Size', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                    const SizedBox(height: 10),
                    Row(
                      children: sizes.map((size) {
                        final selected = size == '40';
                        return Container(
                          margin: const EdgeInsets.only(right: 10),
                          width: 44,
                          height: 44,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: selected ? AppColors.textDark : AppColors.surface,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Text(
                            size,
                            style: TextStyle(color: selected ? Colors.white : AppColors.textDark, fontWeight: FontWeight.w600),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),
                    const Text('Description', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                    const SizedBox(height: 8),
                    const Text(
                      'Lightweight running shoe with breathable mesh upper and soft cushioning for all-day comfort.',
                      style: TextStyle(color: AppColors.textGrey, height: 1.5),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: CustomButton(
                text: 'Add to Cart',
                onPressed: () => Get.toNamed(AppRoutes.cart),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
