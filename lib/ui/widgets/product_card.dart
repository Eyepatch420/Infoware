import 'package:flutter/material.dart';

import 'package:apigetting/data/models/product_model.dart';

/// File Responsibility: Present a product item in list or grid contexts.
///
/// This widget is presentation-only: it accepts a [ProductModel] and
/// displays image, title, category and price. It intentionally has no
/// tap handling or business logic; parent widgets should wrap it with
/// interactive handlers (e.g., InkWell) if needed.
class ProductCard extends StatelessWidget {
  /// The product to display.
  final ProductModel product;

  /// Creates a [ProductCard] for [product].
  const ProductCard({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Image with fallback for errors
            ClipRRect(
              borderRadius: BorderRadius.circular(6.0),
              child: SizedBox(
                width: 72,
                height: 72,
                child: product.image.isNotEmpty
                    ? Image.network(
                        product.image,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stack) => const Icon(Icons.broken_image, size: 40),
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return const Center(child: CircularProgressIndicator(strokeWidth: 2));
                        },
                      )
                    : const Center(child: Icon(Icons.image_not_supported, size: 40)),
              ),
            ),
            const SizedBox(width: 12.0),
            // Title and category
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 6.0),
                  Text(
                    product.category,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12.0),
            // Price
            Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
