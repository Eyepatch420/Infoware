import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:apigetting/providers/cart_provider.dart';
import 'package:apigetting/ui/widgets/cart/cart_item_tile.dart';
import 'package:apigetting/ui/widgets/cart/cart_summary_bar.dart';
import 'package:apigetting/ui/widgets/cart/empty_cart_view.dart';

/// File Responsibility: Display current cart items and allow quantity
/// updates/removals. The UI delegates state management to [CartProvider]
/// and only calls the provider's methods to mutate the cart.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: () => context.read<CartProvider>().clearCart(),
          ),
        ],
      ),
      body: Consumer<CartProvider>(
        builder: (context, cart, _) {
          if (cart.isEmpty) {
            return const EmptyCartView();
          }

          final entries = cart.items.entries.toList();

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: entries.length,
                  itemBuilder: (context, index) {
                    final entry = entries[index];
                    return CartItemTile(
                      productId: entry.key,
                      item: entry.value,
                      cart: cart,
                    );
                  },
                ),
              ),
              CartSummaryBar(cart: cart),
            ],
          );
        },
      ),
    );
  }
}
