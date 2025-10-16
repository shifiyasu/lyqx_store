import 'package:go_router/go_router.dart';
import 'package:lyqx_store/screens/bottom_nav_screen.dart';
import 'package:lyqx_store/screens/login_screen.dart';
import 'package:lyqx_store/screens/product_screen.dart';
import 'package:lyqx_store/screens/welcome_screen.dart';
import 'package:lyqx_store/data/models/product.dart';
import 'package:lyqx_store/services/di/injection.dart';
import 'package:lyqx_store/services/shared_preferences/shared_preferences_service.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  redirect: (context, state) {
    // Access the SharedPreferencesService directly
    final prefsService = getIt<SharedPreferencesService>();
    final token = prefsService.getAuthToken();

    final isLoggedIn = token != null && token.isNotEmpty;

    // Redirect to WelcomeScreen if user is not logged in
    if (!isLoggedIn && state.uri.toString() == '/') {
      return WelcomeScreen.routeName;
    }

    // Redirect to home if user is logged in and currently on WelcomeScreen
    if (isLoggedIn && state.uri.toString() == WelcomeScreen.routeName) {
      return '/';
    }

    return null; // no redirect
  },
  routes: [
    GoRoute(path: '/', builder: (context, state) => const BottomNavScreen()),
    GoRoute(
      path: WelcomeScreen.routeName,
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: LoginScreen.routeName,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: ProductScreen.routeName,
      builder: (context, state) {
        final product = state.extra as Product;
        return ProductScreen(product: product);
      },
    ),
  ],
);
