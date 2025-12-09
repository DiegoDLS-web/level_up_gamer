// lib/models/review.dart

class Review {
  final String userId; // Quién hizo la reseña
  final String userName; // Nombre del usuario
  final String productId; // A qué producto aplica
  final double rating; // Calificación (ej: 1.0 a 5.0)
  final String comment; // El texto de la reseña
  final DateTime date; // Fecha de la reseña

  Review({
    required this.userId,
    required this.userName,
    required this.productId,
    required this.rating,
    required this.comment,
    required this.date,
  });
}