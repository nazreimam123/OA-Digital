import 'package:get/get.dart';
import 'app_routes.dart';
import '../../views/auth/login_view.dart';
import '../../views/auth/register_view.dart';
import '../../views/home/home_view.dart';
import '../../views/category/category_view.dart';
import '../../views/product/product_list_view.dart';
import '../../views/product/product_detail_view.dart';
import '../../views/cart/cart_view.dart';
import '../../views/checkout/checkout_view.dart';
import '../../views/orders/orders_view.dart';
import '../../views/orders/order_success_view.dart';
import '../../views/orders/order_tracking_view.dart';
import '../../views/profile/profile_view.dart';
import '../../views/profile/edit_profile_view.dart';
import '../../views/search/search_view.dart';

// Splash View implemented inline or separately
import 'package:flutter/material.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Get.offAllNamed(AppRoutes.LOGIN);
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_bag_outlined,
                size: 80, color: Color(0xFF6366F1)),
            SizedBox(height: 16),
            Text(
              'OA Digital',
              style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6366F1)),
            ),
            SizedBox(height: 24),
            CircularProgressIndicator(color: Color(0xFF6366F1)),
          ],
        ),
      ),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;
  final List<Widget> _screens = [
    const HomeView(),
    const CategoryView(),
    const CartView(),
    const OrdersView(),
    const ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF6366F1),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.grid_view), label: 'Categories'),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long), label: 'Orders'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class AppPages {
  static const INITIAL = AppRoutes.SPLASH;

  static final routes = [
    GetPage(
      name: AppRoutes.SPLASH,
      page: () => const SplashView(),
    ),
    GetPage(
      name: AppRoutes.LOGIN,
      page: () => const LoginView(),
    ),
    GetPage(
      name: AppRoutes.REGISTER,
      page: () => const RegisterView(),
    ),
    GetPage(
      name: AppRoutes.HOME_NAVIGATION,
      page: () => const MainNavigationScreen(),
    ),
    GetPage(
      name: AppRoutes.CATEGORY,
      page: () => const CategoryView(),
    ),
    GetPage(
      name: AppRoutes.PRODUCT_LIST,
      page: () => const ProductListView(),
    ),
    GetPage(
      name: AppRoutes.PRODUCT_DETAIL,
      page: () => const ProductDetailView(),
    ),
    GetPage(
      name: AppRoutes.CART,
      page: () => const CartView(),
    ),
    GetPage(
      name: AppRoutes.CHECKOUT,
      page: () => const CheckoutView(),
    ),
    GetPage(
      name: AppRoutes.ORDER_SUCCESS,
      page: () => const OrderSuccessView(),
    ),
    GetPage(
      name: AppRoutes.ORDERS_HISTORY,
      page: () => const OrdersView(),
    ),
    GetPage(
      name: AppRoutes.ORDER_TRACKING,
      page: () => const OrderTrackingView(),
    ),
    GetPage(
      name: AppRoutes.PROFILE,
      page: () => const ProfileView(),
    ),
    GetPage(
      name: AppRoutes.EDIT_PROFILE,
      page: () => const EditProfileView(),
    ),
    GetPage(
      name: AppRoutes.SEARCH,
      page: () => const SearchView(),
    ),
  ];
}
