/// File Responsibility: Minimal HTTP client for performing GET requests
/// against the Fake Store API. This layer only performs network I/O and does
/// NOT perform JSON-to-model mapping, caching, or any business logic.

import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/constants/api_constants.dart';

/// A stateless, reusable service that exposes simple GET operations used by
/// repositories. It throws descriptive [Exception]s on error so callers may
/// handle them as appropriate.
class ApiService {
  /// Creates a new [ApiService]. Stateless and therefore constructor has no
  /// parameters.
  const ApiService();

  /// Fetches the list of products from `${ApiConstants.baseUrl}${ApiConstants.productsEndpoint}`.
  ///
  /// On success (HTTP 200) returns the decoded JSON as a `List<dynamic>`.
  /// On failure throws an [Exception] with a descriptive message.
  Future<List<dynamic>> fetchProducts() async {
    final uri = Uri.parse('${ApiConstants.baseUrl}${ApiConstants.productsEndpoint}');

    try {
      final response = await http.get(uri);

      if (response.statusCode != 200) {
        throw Exception('API failure: fetchProducts returned status ${response.statusCode}');
      }

      final decoded = jsonDecode(response.body);
      if (decoded is List<dynamic>) {
        return decoded;
      }

      throw Exception('Invalid response: expected a JSON list for fetchProducts');
    } catch (e) {
      throw Exception('Network error while fetching products: $e');
    }
  }

  /// Fetches a single product by [id] from `${ApiConstants.baseUrl}/products/$id`.
  ///
  /// On success (HTTP 200) returns the decoded JSON as a `Map<String, dynamic>`.
  /// On failure throws an [Exception] with a descriptive message.
  Future<Map<String, dynamic>> fetchProductById(int id) async {
    final uri = Uri.parse('${ApiConstants.baseUrl}/products/$id');

    try {
      final response = await http.get(uri);

      if (response.statusCode != 200) {
        throw Exception('API failure: fetchProductById($id) returned status ${response.statusCode}');
      }

      final decoded = jsonDecode(response.body);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }

      throw Exception('Invalid response: expected a JSON object for fetchProductById($id)');
    } catch (e) {
      throw Exception('Network error while fetching product $id: $e');
    }
  }
}
