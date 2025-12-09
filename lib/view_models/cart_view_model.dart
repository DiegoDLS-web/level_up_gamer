// lib/view_models/cart_view_model.dart

import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../services/cart_service.dart';
import 'auth_view_model.dart'; // Necesario para el estado del usuario

class CartViewModel with ChangeNotifier {
  final CartService _cartService = CartService();
  final AuthViewModel _authViewModel;

  CartViewModel(this._authViewModel); // Recibe el AuthViewModel

  List<CartItem> get items => _cartService.items;
  int get itemCount => items.length;

  // Determinar si aplicar el descuento (basado en el usuario logeado)
  bool get shouldApplyDuocDiscount => _authViewModel.user?.hasDuocDiscount ?? false;

  double get subtotal => _cartService.getSubtotal();
  
  // Precio total CON descuento si aplica
  double get total => _cartService.getTotal(applyDuocDiscount: shouldApplyDuocDiscount);

  double get discountAmount {
    if (shouldApplyDuocDiscount) {
      return subtotal * 0.20; // 20% de descuento
    }
    return 0.0;
  }

  void addItem(Product product, {int quantity = 1}) {
    _cartService.addItem(product, quantity: quantity);
    notifyListeners();
  }

  void removeItem(String productCode) {
    _cartService.removeItem(productCode);
    notifyListeners();
  }

  void updateQuantity(String productCode, int newQuantity) {
    _cartService.updateItemQuantity(productCode, newQuantity);
    notifyListeners();
  }

  void clearCart() {
    _cartService.clearCart();
    notifyListeners();
  }
}