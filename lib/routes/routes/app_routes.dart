import 'package:get/get.dart';
import 'package:shopnest/views/cart_page.dart';
import 'package:shopnest/views/checkout_page.dart';
import 'package:shopnest/views/home_page.dart';
import 'package:shopnest/views/login_page.dart';
import 'package:shopnest/views/product_details_page.dart';
import 'package:shopnest/views/profile_page.dart';
import 'package:shopnest/views/sign_up_page.dart';
import 'package:shopnest/views/wishlist_page.dart';


class AppRoutes {
  static const String login = '/login';
  static const String signUp = '/sign-up';
  static const String home = '/home';
  static const String productDetails = '/product-details';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String wishlist = '/wishlist';
  static const String profile = '/profile';

  static final pages = [
    GetPage(name: login, page: () => const LoginPage()),
    GetPage(name: signUp, page: () => const SignUpPage()),
    GetPage(name: home, page: () => const HomePage()),
    GetPage(name: productDetails, page: () => const ProductDetailsPage()),
    GetPage(name: cart, page: () => const CartPage()),
    GetPage(name: checkout, page: () => const CheckoutPage()),
    GetPage(name: wishlist, page: () => const WishlistPage()),
    GetPage(name: profile, page: () => const ProfilePage()),
  ];
}
