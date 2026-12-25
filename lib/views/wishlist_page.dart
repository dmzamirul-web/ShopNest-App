import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopnest/routes/routes/app_routes.dart';
import '../utils/app_colors.dart';
import '../utils/custom_button.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist'), backgroundColor: Colors.transparent, elevation: 0),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.favorite_border, size: 72, color: AppColors.textGrey),
            const SizedBox(height: 16),
            const Text('Your wishlist is empty', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Save items you love to find them easily later.', textAlign: TextAlign.center, style: TextStyle(color: AppColors.textGrey)),
            const SizedBox(height: 24),
            CustomButton(
              text: 'Explore Products',
              onPressed: () => Get.offAllNamed(AppRoutes.home),
            ),
          ],
        ),
      ),
    );
  }
}
