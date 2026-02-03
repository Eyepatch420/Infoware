import 'package:flutter/foundation.dart';

import '../data/models/product_model.dart';

/// File Responsibility: In-memory shopping cart management for the app.
///
/// This provider stores cart items in an in-memory [Map] keyed by
/// `productId` to allow O(1) lookups and efficient quantity updates. It does
/// not perform persistence or networking and is intended for UI state only.
class CartProvider extends ChangeNotifier {
  /// Internal map of productId -> CartItem.
  final Map<int, CartItem> _items = {};

  /// Creates a new [CartProvider].
  CartProvider();

  /// A map view of the cart items. The returned map is unmodifiable to
  /// prevent external mutation.
  Map<int, CartItem> get items => Map.unmodifiable(_items);

  /// Total number of item units in the cart (sum of quantities).
  int get totalItems => _items.values.fold<int>(0, (s, item) => s + item.quantity);

  /// Total price of all items in the cart (sum of product.price * quantity).
  double get totalPrice => _items.values.fold<double>(0.0, (s, item) => s + item.product.price * item.quantity);

  /// Whether the cart has no items.
  bool get isEmpty => _items.isEmpty;

  /// Adds [product] to the cart. If the product already exists its quantity is
  /// incremented by one; otherwise it's added with quantity = 1.
  ///
  /// Calls [notifyListeners] after state is updated.
  void addToCart(ProductModel product) {
    final id = product.id;
    final existing = _items[id];
    if (existing != null) {
      existing.quantity += 1;
    } else {
      _items[id] = CartItem(product: product, quantity: 1);
    }
    notifyListeners();
  }

  /// Removes the item with [productId] entirely from the cart.
  ///
  /// Calls [notifyListeners] after state is updated.
  void removeFromCart(int productId) {
    if (_items.containsKey(productId)) {
      _items.remove(productId);
      notifyListeners();
    }
  }

  /// Increments the quantity for [productId] by one. If the item does not
  /// exist it is added with quantity = 1.
  void incrementQuantity(int productId) {
    final existing = _items[productId];
    if (existing != null) {
      existing.quantity += 1;
    }
    notifyListeners();
  }

  /// Decrements the quantity for [productId] by one. If quantity reaches 0
  /// the item is removed from the cart.
  void decrementQuantity(int productId) {
    final existing = _items[productId];
    if (existing == null) {
      return;
    }

    existing.quantity -= 1;
    if (existing.quantity <= 0) {
      _items.remove(productId);
    }

    notifyListeners();
  }

  /// Clears all items from the cart.
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}

/// Lightweight cart item model kept inside the provider file.
///
/// It couples a [ProductModel] with a mutable [quantity]. The decision to
/// store cart items in a [Map] keyed by `product.id` simplifies update and
/// removal operations compared to a [List].
class CartItem {
  final ProductModel product;
  int quantity;

  CartItem({required this.product, required this.quantity});
}
