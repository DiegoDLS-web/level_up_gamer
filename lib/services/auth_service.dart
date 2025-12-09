// lib/services/auth_service.dart

import '../models/user.dart';

class AuthService {
  User? _currentUser;
  User? get currentUser => _currentUser;

  Future<User> registerUser({
    required String email,
    required String name,
    required DateTime dob, // Date of Birth
    String? referralCode,
  }) async {
    
    // 1. VALIDACIÓN DE EDAD (MAYOR DE 18 AÑOS)
    final today = DateTime.now();
    final age = today.year - dob.year;
    final isEighteen = age > 18 || (age == 18 && today.month >= dob.month && today.day >= dob.day);

    if (!isEighteen) {
      throw Exception('Debe ser mayor de 18 años para registrarse en Level-Up Gamer.');
    }

    // 2. APLICACIÓN DE DESCUENTO DUOC
    final bool hasDuocDiscount = email.toLowerCase().endsWith('@duoc.cl') || email.toLowerCase().endsWith('@alumnos.duoc.cl');
    
    // 3. CREACIÓN DEL USUARIO (simulado)
    final newUser = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(), // ID único simulado
      email: email,
      name: name,
      dateOfBirth: dob,
      referralCode: referralCode,
      hasDuocDiscount: hasDuocDiscount, // 20% de descuento
      levelUpPoints: referralCode != null ? 50 : 0, // Puntos iniciales por referido (simulación)
      level: 1,
    );

    // Guarda el usuario simulado como actual
    _currentUser = newUser;
    return newUser;
  }

  // Lógica de inicio de sesión (simulada - simplemente asume éxito si existe el usuario)
  Future<User?> loginUser(String email, String password) async {
    if (_currentUser?.email == email) {
      return _currentUser;
    }
    throw Exception('Credenciales inválidas o usuario no registrado en esta sesión.');
  }

  void logout() {
    _currentUser = null;
  }
}