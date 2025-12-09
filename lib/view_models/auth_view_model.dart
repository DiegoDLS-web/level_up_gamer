// lib/view_models/auth_view_model.dart

import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/auth_service.dart';

class AuthViewModel with ChangeNotifier {
  final AuthService _authService = AuthService();
  User? _user;
  bool _isLoading = false;

  User? get user => _user;
  bool get isAuthenticated => _user != null;
  bool get isLoading => _isLoading;

  Future<void> register({
    required String email,
    required String name,
    required DateTime dob,
    String? referralCode,
  }) async {
    _isLoading = true;
    notifyListeners();
    try {
      final newUser = await _authService.registerUser(
        email: email, 
        name: name, 
        dob: dob, 
        referralCode: referralCode,
      );
      _user = newUser;
    } catch (e) {
      // Manejo de error de registro (ej. menor de 18 años)
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Para futuros requisitos: gestionar la actualización de puntos, niveles, etc.
  void addLevelUpPoints(int points) {
    if (_user != null) {
      _user!.levelUpPoints += points;
      // Lógica para subir de nivel basada en puntos LevelUp
      if (_user!.levelUpPoints > 500 && _user!.level < 2) {
        _user!.level = 2;
      }
      notifyListeners();
    }
  }

  void logout() {
    _authService.logout();
    _user = null;
    notifyListeners();
  }
}