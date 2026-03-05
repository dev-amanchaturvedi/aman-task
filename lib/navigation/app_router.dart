import 'package:aman_task/core/data/mock_data.dart';
import 'package:aman_task/screens/auth/sign_in_screen.dart';
import 'package:aman_task/screens/cart/add_address_screen.dart';
import 'package:aman_task/screens/cart/cart_screen.dart';
import 'package:aman_task/screens/main/main_screen.dart';
import 'package:aman_task/screens/onboarding/onboarding_screen.dart';
import 'package:aman_task/screens/product_detail/product_detail_screen.dart';
import 'package:aman_task/screens/search/search_screen.dart';
import 'package:aman_task/screens/splash/splash_screen.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const signIn = '/sign-in';
  static const signUp = '/sign-up';
  static const main = '/main';
  static const cart = '/cart';
  static const search = '/search';
  static const productDetail = '/product-detail';
  static const addAddress = '/add-address';
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppRoutes.onboarding,
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: AppRoutes.signIn,
      builder: (context, state) => const SignInScreen(),
    ),
    GoRoute(
      path: AppRoutes.signUp,
      builder: (context, state) => const SignUpScreen(),
    ),
    GoRoute(
      path: AppRoutes.main,
      builder: (context, state) => const MainScreen(),
    ),
    GoRoute(
      path: '${AppRoutes.productDetail}/:id',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '1';
        final product = MockData.products.firstWhere(
          (p) => p.id == id,
          orElse: () => MockData.products.first,
        );
        return ProductDetailScreen(product: product);
      },
    ),
    GoRoute(
      path: AppRoutes.cart,
      builder: (context, state) => const CartScreen(),
    ),
    GoRoute(
      path: AppRoutes.search,
      builder: (context, state) => const SearchScreen(),
    ),
    GoRoute(
      path: AppRoutes.addAddress,
      builder: (context, state) => const AddAddressScreen(),
    ),
  ],
);
