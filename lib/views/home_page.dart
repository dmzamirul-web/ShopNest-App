import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopnest/routes/routes/app_routes.dart';
import '../utils/app_colors.dart';
import '../utils/custom_text_field.dart';
import '../utils/product_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = ['All', 'Shoes', 'Audio', 'Watches', 'Bags'];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Hello, Rahim', style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
                      Text('Find your style', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  GestureDetector(
                    onTap: () => Get.toNamed(AppRoutes.profile),
                    child: const CircleAvatar(
                      backgroundColor: AppColors.surface,
                      child: Icon(Icons.notifications_none, color: AppColors.textDark),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const CustomTextField(
                label: '',
                hintText: 'Search products...',
                prefixIcon: Icons.search,
                suffixIcon: Icons.tune,
              ),
              const SizedBox(height: 20),
              // Banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.darkCard,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('NEW SEASON', style: TextStyle(color: AppColors.textGrey, fontSize: 11)),
                          const SizedBox(height: 6),
                          const Text(
                            'Up to 40% Off',
                            style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            ),
                            child: const Text('Shop Now'),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.headphones, color: Colors.indigoAccent, size: 70),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Categories
              SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final isSelected = index == 0;
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: isSelected ? AppColors.primary : AppColors.border),
                      ),
                      child: Text(
                        categories[index],
                        style: TextStyle(
                          color: isSelected ? Colors.white : AppColors.textDark,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Popular Products', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  TextButton(
                    onPressed: () {},
                    child: const Text('See all', style: TextStyle(color: AppColors.primary)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.78,
                children: [
                  ProductCard(
                    title: 'Air Runner',
                    price: '\$89',
                    icon: Icons.directions_run,
                    iconColor: AppColors.primary,
                    onTap: () => Get.toNamed(AppRoutes.productDetails),
                  ),
                  ProductCard(
                    title: 'Studio Beat',
                    price: '\$129',
                    icon: Icons.headphones,
                    iconColor: Colors.indigo,
                    onTap: () => Get.toNamed(AppRoutes.productDetails),
                  ),
                  ProductCard(
                    title: 'Pulse Watch',
                    price: '\$149',
                    icon: Icons.watch,
                    iconColor: Colors.black87,
                    onTap: () => Get.toNamed(AppRoutes.productDetails),
                  ),
                  ProductCard(
                    title: 'Urban Pack',
                    price: '\$79',
                    icon: Icons.backpack,
                    iconColor: Colors.teal,
                    onTap: () => Get.toNamed(AppRoutes.productDetails),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textGrey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 1) Get.toNamed(AppRoutes.wishlist);
          if (index == 2) Get.toNamed(AppRoutes.cart);
          if (index == 3) Get.toNamed(AppRoutes.profile);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Wishlist'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
