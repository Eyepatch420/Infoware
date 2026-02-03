import 'package:flutter/material.dart';
import 'package:apigetting/providers/cart_provider.dart';

class CartItemTile extends StatelessWidget {
  final int productId;
  final CartItem item;
  final CartProvider cart;

  const CartItemTile({
    super.key,
    required this.productId,
    required this.item,
    required this.cart,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12.0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.product.title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 6),
                  Text('\$${item.product.price.toStringAsFixed(2)}'),
                ],
              ),
            ),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: () => cart.decrementQuantity(productId),
                ),
                Text('${item.quantity}'),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: () => cart.incrementQuantity(productId),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => cart.removeFromCart(productId),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
