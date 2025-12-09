// lib/services/review_service.dart

import '../models/review.dart';

class ReviewService {
  // Simulación de almacenamiento de reseñas en memoria
  final List<Review> _reviews = [
    // Reseñas de ejemplo para PlayStation 5 (CO001)
    Review(
      userId: 'user1',
      userName: 'NicoGamer',
      productId: 'CO001',
      rating: 5.0,
      comment: '¡La mejor consola que he comprado! Tiempos de carga ultrarrápidos.',
      date: DateTime(2025, 11, 10),
    ),
    // Reseñas de ejemplo para Silla Gamer Secretlab Titan (SG001)
    Review(
      userId: 'user2',
      userName: 'ProPlayerCL',
      productId: 'SG001',
      rating: 4.5,
      comment: 'Muy cómoda para largas sesiones. Un poco cara, pero vale la pena.',
      date: DateTime(2025, 12, 1),
    ),
  ];

  // Obtener reseñas para un producto específico
  Future<List<Review>> getReviewsForProduct(String productId) async {
    // Simula un retraso de red
    await Future.delayed(const Duration(milliseconds: 500));
    return _reviews.where((r) => r.productId == productId).toList();
  }

  // Añadir una nueva reseña
  Future<void> addReview(Review review) async {
    // Simula un retraso de red
    await Future.delayed(const Duration(milliseconds: 300));
    _reviews.add(review);
  }
}