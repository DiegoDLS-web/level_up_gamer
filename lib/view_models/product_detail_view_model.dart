// lib/view_models/product_detail_view_model.dart

import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/review.dart';
import '../services/review_service.dart';

class ProductDetailViewModel with ChangeNotifier {
  final ReviewService _reviewService = ReviewService();
  
  Product? _product;
  List<Review> _reviews = [];
  bool _isLoadingReviews = false;

  Product? get product => _product;
  List<Review> get reviews => _reviews;
  bool get isLoadingReviews => _isLoadingReviews;

  // Carga las reseñas del producto
  Future<void> loadProductDetails(Product product) async {
    _product = product;
    notifyListeners(); // Notifica que el producto ha cambiado

    _isLoadingReviews = true;
    notifyListeners();

    try {
      _reviews = await _reviewService.getReviewsForProduct(product.code);
    } catch (e) {
      debugPrint('Error loading reviews: $e');
      _reviews = [];
    } finally {
      _isLoadingReviews = false;
      notifyListeners();
    }
  }

  // Añade una reseña y actualiza la lista
  Future<void> submitReview(Review newReview) async {
    try {
      await _reviewService.addReview(newReview);
      // Recarga o añade la nueva reseña a la lista
      _reviews.insert(0, newReview); // Añade al inicio para que se vea primero
      notifyListeners();
    } catch (e) {
      debugPrint('Error submitting review: $e');
      rethrow;
    }
  }
}