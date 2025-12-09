// lib/models/product.dart

class Product {
  final String code; 
  final String category; 
  final String name; 
  final double priceCLP; 
  final String description;
  final String manufacturer;
  final double rating; 

  Product({
    required this.code,
    required this.category,
    required this.name,
    required this.priceCLP,
    required this.description,
    this.manufacturer = 'Desconocido', 
    this.rating = 0.0,
  });

  String get formattedPrice => '\$${priceCLP.toStringAsFixed(0)} CLP';
}