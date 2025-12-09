// lib/models/user.dart

class User {
  final String id;
  String email;
  String name;
  DateTime dateOfBirth; // Para validar ser mayor de 18 años
  String? referralCode; // Código de referidos ingresado al registrarse
  int levelUpPoints; // Puntos LevelUp para gamificación
  int level; // Nivel basado en puntos
  bool hasDuocDiscount; // 20% de descuento por correo Duoc

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.dateOfBirth,
    this.referralCode,
    this.levelUpPoints = 0,
    this.level = 1,
    this.hasDuocDiscount = false,
  });
}