/// File Responsibility: Application entry point and minimal wiring.
///
/// Sets up the provider tree, theme, and named routes. The app entrypoint
/// remains small and free of business logic or network calls; fetching and
/// persistence are handled in providers/repositories.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'routes/app_routes.dart';

import 'data/services/api_service.dart';
import 'data/repositories/product_repository.dart';
import 'providers/auth_provider.dart';
import 'providers/product_provider.dart';
import 'providers/cart_provider.dart';
import 'ui/screens/login_screen.dart';
import 'ui/screens/home_screen.dart';
import 'ui/screens/product_detail_screen.dart';
import 'ui/screens/cart_screen.dart';

void main() {
  // Prepare low-level dependencies synchronously and inject into the app.
  final apiService = const ApiService();
  final productRepository = ProductRepository(apiService: apiService);

  runApp(MyApp(productRepository: productRepository));
}

class MyApp extends StatelessWidget {
  /// Injected repository to be provided to the product provider.
  final ProductRepository productRepository;

  const MyApp({Key? key, required this.productRepository}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Provider injection order: Auth, Cart, Product.
    // ProductProvider depends on ProductRepository, which is provided here
    // synchronously via constructor injection (no BuildContext usage).
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>(create: (_) => AuthProvider()),
        ChangeNotifierProvider<CartProvider>(create: (_) => CartProvider()),
        ChangeNotifierProvider<ProductProvider>(
            create: (_) => ProductProvider(repository: productRepository)),
      ],
      child: Consumer<AuthProvider>(
        builder: (context, auth, _) {
          // Determine initialRoute synchronously from AuthProvider state.
          final initialRoute = auth.isLoggedIn ? AppRoutes.home : AppRoutes.login;

          return MaterialApp(
            title: 'API Getting',
            theme: AppTheme.lightTheme,
            initialRoute: initialRoute,
            routes: {
              AppRoutes.login: (_) => const LoginScreen(),
              AppRoutes.home: (_) => const HomeScreen(),
              AppRoutes.productDetail: (_) => const ProductDetailScreen(),
              AppRoutes.cart: (_) => const CartScreen(),
            },
          );
        },
      ),
    );
  }
}

