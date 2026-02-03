import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:apigetting/providers/product_provider.dart';
import 'package:apigetting/providers/cart_provider.dart';
import 'package:apigetting/ui/widgets/loading_widget.dart';
import 'package:apigetting/ui/widgets/error_widget.dart';
import 'package:apigetting/data/models/product_model.dart';

/// File Responsibility: Display full product details and allow adding/removing
/// the product to/from the cart. This screen reads the product id from the
/// route arguments and requests the product detail from [ProductProvider]. It
/// does not perform network calls directly and uses [CartProvider] for cart
/// mutations.
class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({Key? key}) : super(key: key);

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  bool _isInit = false;
  int? _productId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInit) {
      final args = ModalRoute.of(context)?.settings.arguments;
      int? id;

      if (args is Map && args['id'] != null) {
        final dynamic v = args['id'];
        if (v is int) id = v;
        else if (v is String) id = int.tryParse(v);
      }

      _productId = id;

      if (_productId != null) {
        // Trigger fetching product detail; do not await here.
        Provider.of<ProductProvider>(context, listen: false).fetchProductById(_productId!);
      }

      _isInit = true;
    }
  }

  void _toggleCart(ProductModel product) {
    final cart = Provider.of<CartProvider>(context, listen: false);
    final inCart = cart.items.containsKey(product.id);

    if (inCart) {
      cart.removeFromCart(product.id);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Removed from cart')));
    } else {
      cart.addToCart(product);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to cart')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Product Detail',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF4A4A68),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: const Color(0xFF4A4A68),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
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
            if (_productId == null) {
              return const Center(child: Text('No product specified.'));
            }

            if (provider.isLoading) {
              return const Center(child: LoadingWidget());
            }

            if (provider.errorMessage != null) {
              return Center(child: AppErrorWidget(message: provider.errorMessage));
            }

            final product = provider.selectedProduct;

            if (product == null) {
              return const Center(child: Text('Product not found.'));
            }

            final inCart = Provider.of<CartProvider>(context).items.containsKey(product.id);

            return Column(
              children: [
                SizedBox(height: kToolbarHeight + MediaQuery.of(context).padding.top + 20),
                // --- Product Image ---
                Hero(
                  tag: 'hero-product-${product.id}',
                  child: Container(
                    height: 220,
                    width: 220,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: product.image.isNotEmpty
                          ? Image.network(
                              product.image,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => const Icon(Icons.image, size: 80, color: Colors.grey),
                            )
                          : const Center(child: Icon(Icons.image_not_supported, size: 80, color: Colors.grey)),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // --- Content Section ---
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xFFE0D8F1),
                          blurRadius: 20,
                          offset: Offset(0, -10),
                        )
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // --- Title & Category ---
                        Text(
                          product.title,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF333333),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          product.category,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF9B8BC0),
                          ),
                        ),
                        const SizedBox(height: 16),
                        // --- Description ---
                        Expanded(
                          child: SingleChildScrollView(
                            child: Text(
                              product.description,
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.black.withOpacity(0.6),
                                height: 1.5,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        // --- Price & Rating ---
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              '\$${product.price.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF333333),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF0EDF5),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.star, color: Colors.amber, size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${product.rating.rate} (${product.rating.count})',
                                    style: const TextStyle(
                                      color: Color(0xFF6B5E8D),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        // --- CTA Button ---
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              gradient: const LinearGradient(
                                colors: [Color(0xFF8A77D2), Color(0xFF638ECB)],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF8A77D2).withOpacity(0.4),
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                )
                              ],
                            ),
                            child: ElevatedButton(
                              onPressed: () => _toggleCart(product),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25),
                                ),
                              ),
                              child: Text(
                                inCart ? 'Remove from Cart' : 'Add to Cart',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            );
          },
        ),
      ),
    );
  }
}