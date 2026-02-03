import '../services/api_service.dart';
import '../models/product_model.dart';

/// File Responsibility: Repository that converts raw API JSON data into
/// strongly typed domain models and exposes simple data retrieval methods.
///
/// The repository delegates all HTTP operations to [ApiService] and focuses on
/// mapping/parsing concerns. It deliberately does not perform caching or any
/// business rules.
class ProductRepository {
  /// Underlying API service used to perform network requests.
  final ApiService apiService;

  /// Creates a new [ProductRepository].
  ProductRepository({required this.apiService});

  /// Fetches all products using [ApiService.fetchProducts] and converts each
  /// JSON map into a [ProductModel].
  ///
  /// Throws [Exception] when the API response is not a JSON list or when an
  /// individual item cannot be parsed into a [ProductModel]. Exceptions from
  /// [ApiService] are allowed to propagate.
  Future<List<ProductModel>> getProducts() async {
    final rawList = await apiService.fetchProducts();

    // Defensive: ensure we received a list
    if (rawList is! List) {
      throw Exception('Invalid response: expected a JSON list for products');
    }

    // Map each entry to ProductModel, validating shape
    return rawList.map<ProductModel>((item) {
      if (item is Map) {
        // Ensure proper typing for JSON map
        final map = Map<String, dynamic>.from(item as Map);
        return ProductModel.fromJson(map);
      }

      throw Exception('Invalid product item type: expected Map<String, dynamic>');
    }).toList();
  }

  /// Fetches a single product by [id] using [ApiService.fetchProductById] and
  /// converts the resulting JSON map into a [ProductModel].
  ///
  /// Throws [Exception] if the response is not a JSON object. Exceptions from
  /// [ApiService] are allowed to propagate.
  Future<ProductModel> getProductById(int id) async {
    final raw = await apiService.fetchProductById(id);

    if (raw is! Map) {
      throw Exception('Invalid response: expected a JSON object for product id $id');
    }

    final map = Map<String, dynamic>.from(raw as Map);
    return ProductModel.fromJson(map);
  }
}
