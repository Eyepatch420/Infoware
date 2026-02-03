/// File Responsibility: Strongly-typed data models representing products
/// returned by the Fake Store API.
///
/// This file contains plain Dart models with `fromJson` / `toJson` helpers
/// and minimal, deterministic parsing logic (no network or business rules).

/// Model representing a product from the Fake Store API.
class ProductModel {
  /// Unique identifier for the product.
  final int id;

  /// Product title.
  final String title;

  /// Product price as a double.
  final double price;

  /// Product description text.
  final String description;

  /// Product category name.
  final String category;

  /// URL to the product image.
  final String image;

  /// Rating information for the product.
  final RatingModel rating;

  /// Creates a new immutable [ProductModel].
  const ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });

  /// Creates a [ProductModel] from a JSON map.
  ///
  /// Expects the JSON structure provided by the Fake Store API. Numeric
  /// values are converted safely using `num` -> `double`/`int` conversions.
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      description: json['description'] as String,
      category: json['category'] as String,
      image: json['image'] as String,
      rating: RatingModel.fromJson(Map<String, dynamic>.from(json['rating'] as Map)),
    );
  }

  /// Converts this [ProductModel] into a JSON-compatible map.
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'price': price,
        'description': description,
        'category': category,
        'image': image,
        'rating': rating.toJson(),
      };
}

/// Model representing product rating information.
class RatingModel {
  /// Average rating value.
  final double rate;

  /// Number of ratings.
  final int count;

  /// Creates a new immutable [RatingModel].
  const RatingModel({required this.rate, required this.count});

  /// Creates a [RatingModel] from a JSON map.
  factory RatingModel.fromJson(Map<String, dynamic> json) {
    return RatingModel(
      rate: (json['rate'] as num).toDouble(),
      count: (json['count'] as num).toInt(),
    );
  }

  /// Converts this [RatingModel] into a JSON-compatible map.
  Map<String, dynamic> toJson() => {
        'rate': rate,
        'count': count,
      };
}
