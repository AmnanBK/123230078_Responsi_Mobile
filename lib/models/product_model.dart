import 'package:hive/hive.dart';
part 'product_model.g.dart';

@HiveType(typeId: 0)
class Product {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final double? price;

  @HiveField(3)
  final String? image;

  @HiveField(4)
  final String? description;

  @HiveField(5)
  final double? rating;

  Product({
    required this.id,
    required this.name,
    this.price,
    this.image,
    this.description,
    this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      name: json['title'] ?? 'No Title',
      price: (json['price'] as num).toDouble(),
      image: json['image'],
      description: json['description'],
      rating: json['rating'] != null && json['rating']['rate'] != null
          ? (json['rating']['rate'] as num).toDouble()
          : null,
    );
  }
}
