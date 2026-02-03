/// File Responsibility: API endpoint constants and related string patterns.
///
/// NOTE: Do not include secrets or HTTP logic here. Keep values as plain
/// string constants for use by higher-level services and repositories.
class ApiConstants {
  ApiConstants._();

  /// Base URL for the Fake Store API used by the demo/repository layer.
  static const String baseUrl = 'https://fakestoreapi.com';

  /// Endpoint to fetch the full list of products (append to [baseUrl]).
  static const String productsEndpoint = '/products';

  /// Pattern for a single product endpoint. Replace `{id}` with the product id
  /// when constructing a concrete URL, e.g. `'$baseUrl/products/1'`.
  static const String singleProductEndpoint = '/products/{id}';
} 
