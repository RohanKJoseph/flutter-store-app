// product_model.dart
// Generated Dart models for the provided JSON array of products.

import 'dart:convert';

/// Represents a product item.
class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final Rating rating;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });

  Product copyWith({
    int? id,
    String? title,
    double? price,
    String? description,
    String? category,
    String? image,
    Rating? rating,
  }) {
    return Product(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      description: description ?? this.description,
      category: category ?? this.category,
      image: image ?? this.image,
      rating: rating ?? this.rating,
    );
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      title: json['title'] ?? '',
      price: _toDouble(json['price']),
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      image: json['image'] ?? '',
      rating: Rating.fromJson(json['rating'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'category': category,
      'image': image,
      'rating': rating.toJson(),
    };
  }

  @override
  String toString() {
    return 'Product(id: $id, title: $title, price: $price, category: $category, rating: $rating)';
  }
}

/// Represents the rating object nested inside a product.
class Rating {
  final double rate;
  final int count;

  Rating({required this.rate, required this.count});

  Rating copyWith({double? rate, int? count}) {
    return Rating(rate: rate ?? this.rate, count: count ?? this.count);
  }

  factory Rating.fromJson(Map<String, dynamic> json) {
    return Rating(
      rate: _toDouble(json['rate']),
      count: json['count'] is int ? json['count'] : int.parse(json['count'].toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {'rate': rate, 'count': count};
  }

  @override
  String toString() => 'Rating(rate: $rate, count: $count)';
}

// Helper: convert numeric values to double safely.
double _toDouble(dynamic value) {
  if (value == null) return 0.0;
  if (value is double) return value;
  if (value is int) return value.toDouble();
  final parsed = double.tryParse(value.toString());
  return parsed ?? 0.0;
}

/// Parse a JSON string (array) into a List<Product>.
List<Product> productsFromJson(String jsonString) {
  final data = json.decode(jsonString);
  if (data is! List) return [];
  return data.map((e) => Product.fromJson(e as Map<String, dynamic>)).toList();
}

/// Convert List<Product> to JSON string.
String productsToJson(List<Product> products) {
  final list = products.map((p) => p.toJson()).toList();
  return json.encode(list);
}

/*
Example usage:

void main() {
  // paste the JSON array into `rawJson` (or fetch from network)
  final rawJson = '''[ ... ]''';
  final products = productsFromJson(rawJson);
  print(products.length);
  print(products.first);

  // convert back to json
  final jsonOut = productsToJson(products);
  print(jsonOut);
}
*/
