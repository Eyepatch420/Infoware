import 'package:flutter/foundation.dart';

import '../data/models/product_model.dart';
import '../data/repositories/product_repository.dart';

/// File Responsibility: Manage product-related state for the UI layer.
///
/// The provider separates UI concerns from data retrieval by depending on a
/// [ProductRepository] to fetch raw data and exposing typed state (models,
/// loading and error indicators). It contains only minimal, testable logic.
class ProductProvider extends ChangeNotifier {
  /// Underlying repository used for data access (injected).
  final ProductRepository repository;

  /// Internal list of products.
  List<ProductModel> _products = [];

  /// Currently selected product (detail view).
  ProductModel? _selectedProduct;

  /// Loading indicator for async operations.
  bool _isLoading = false;

  /// Last error message, if any.
  String? _errorMessage;

  /// Creates a new [ProductProvider] with the required [repository].
  ProductProvider({required this.repository});

  /// Public getter for the products list.
  List<ProductModel> get products => List.unmodifiable(_products);

  /// Public getter for the selected product.
  ProductModel? get selectedProduct => _selectedProduct;

  /// Public getter for loading state.
  bool get isLoading => _isLoading;

  /// Public getter for the latest error message.
  String? get errorMessage => _errorMessage;

  /// Fetches the list of products from the repository and updates state.
  ///
  /// Sets [_isLoading] to true, clears previous errors, and attempts to
  /// retrieve products via the repository. Errors are captured into
  /// [_errorMessage] (no exceptions are thrown from this method). Notifies
  /// listeners when finished.
  Future<void> fetchProducts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final list = await repository.getProducts();
      _products = list;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Fetches a single product by [id] and updates [_selectedProduct].
  ///
  /// Maintains the same loading and error semantics as [fetchProducts].
  Future<void> fetchProductById(int id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final product = await repository.getProductById(id);
      _selectedProduct = product;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Clears selected product and error state without triggering network calls.
  void clearSelection() {
    _selectedProduct = null;
    _errorMessage = null;
    notifyListeners();
  }
}
