import 'package:flutter/material.dart';
import 'package:apigetting/providers/cart_provider.dart';

class CartSummaryBar extends StatelessWidget {
  final CartProvider cart;

  const CartSummaryBar({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Items: ${cart.totalItems}'),
          Text(
            'Total: \$${cart.totalPrice.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
    );
  }
}
