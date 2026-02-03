import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:apigetting/providers/product_provider.dart';
import 'package:apigetting/ui/widgets/loading_widget.dart';
import 'package:apigetting/ui/widgets/error_widget.dart';
import 'package:apigetting/ui/widgets/product_detail/product_image_section.dart';
import 'package:apigetting/ui/widgets/product_detail/product_info_section.dart';
import 'package:apigetting/ui/widgets/product_detail/add_to_cart_button.dart';

/// File Responsibility: Display full product details and allow adding/removing
/// the product to/from the cart. This screen reads the product id from the
/// route arguments and requests the product detail from [ProductProvider]. It
/// does not perform network calls directly and uses [CartProvider] for cart
/// mutations.
class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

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
      if (args is Map && args['id'] != null) {
        _productId = args['id'] is int ? args['id'] : int.tryParse(args['id'].toString());
      }

      if (_productId != null) {
        context.read<ProductProvider>().fetchProductById(_productId!);
      }

      _isInit = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Product Detail'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF6F1FF), Color(0xFFE9E0FF)],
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

            return Column(
              children: [
                SizedBox(height: kToolbarHeight + MediaQuery.of(context).padding.top + 20),
                ProductImageSection(product: product),
                const SizedBox(height: 24),
                ProductInfoSection(product: product),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  child: AddToCartButton(product: product),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}