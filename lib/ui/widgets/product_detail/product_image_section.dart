import 'package:flutter/material.dart';
import 'package:apigetting/data/models/product_model.dart';

class ProductImageSection extends StatelessWidget {
  final ProductModel product;

  const ProductImageSection({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'hero-product-${product.id}',
      child: Container(
        height: 220,
        width: 220,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha((0.05 * 255).round()),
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
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.image, size: 80, color: Colors.grey),
                )
              : const Center(
                  child: Icon(Icons.image_not_supported, size: 80, color: Colors.grey),
                ),
        ),
      ),
    );
  }
}
