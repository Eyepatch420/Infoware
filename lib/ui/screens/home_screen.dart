import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:apigetting/providers/product_provider.dart';
import 'package:apigetting/providers/auth_provider.dart';
import 'package:apigetting/routes/app_routes.dart';
import 'package:apigetting/ui/widgets/loading_widget.dart';
import 'package:apigetting/ui/widgets/error_widget.dart';
import 'package:apigetting/ui/widgets/product_card.dart';
import 'package:apigetting/data/models/product_model.dart';

/// File Responsibility: Display a list of products using [ProductProvider].
///
/// The screen fetches products once in `initState` and reacts to provider
/// state updates: loading, error, empty and data states. Navigation to the
/// product detail screen is performed with named routes and a product id
/// argument.
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    // Fetch products after the first frame so context is available.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<ProductProvider>(context, listen: false);
      provider.fetchProducts();
    });
  }

  void _onLogoutPressed(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context, listen: false);
    auth.logout();
    Navigator.of(context).pushReplacementNamed(AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Products',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
            color: Color(0xFF4A4A68),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: const Color(0xFF4A4A68),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.cart),
            tooltip: 'Cart',
          ),
          IconButton(
            icon: const Icon(Icons.logout_outlined),
            onPressed: () => _onLogoutPressed(context),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFF6F1FF), // Top
              Color(0xFFEFE7FF), // Middle
              Color(0xFFE9E0FF), // Bottom
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Consumer<ProductProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) {
              return const Center(child: LoadingWidget());
            }

            if (provider.errorMessage != null) {
              return Center(child: AppErrorWidget(message: provider.errorMessage));
            }

            final products = provider.products;
            if (products.isEmpty) {
              return RefreshIndicator(
                onRefresh: () => provider.fetchProducts(),
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height * 0.4),
                    const Center(child: Text('No products available. Pull to refresh.')),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () => provider.fetchProducts(),
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 120, 16, 16), // Add top padding for AppBar
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final ProductModel product = products[index];
                  // The ProductCard is assumed to have the desired card styling.
                  // We provide vertical spacing between cards here.
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: InkWell(
                      onTap: () => Navigator.of(context).pushNamed(
                        AppRoutes.productDetail,
                        arguments: {'id': product.id},
                      ),
                      // Hard constraint: Use existing ProductCard, do not modify.
                      // The visual appearance (shadow, radius) is part of ProductCard.
                      child: Hero(
                        tag: 'hero-product-${product.id}',
                        child: ProductCard(product: product),
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}