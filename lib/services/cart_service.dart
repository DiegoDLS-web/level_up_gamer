// lib/services/cart_service.dart

import '../models/cart_item.dart';
import '../models/product.dart';

class CartService {
  // Almacenamiento simulado en memoria
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  void addItem(Product product, {int quantity = 1}) {
    // Verificar si el producto ya existe en el carrito
    final existingItem = _items.firstWhere(
      (item) => item.product.code == product.code,
      orElse: () => CartItem(product: product, quantity: 0),
    );

    if (existingItem.quantity > 0) {
      existingItem.quantity += quantity;
    } else {
      _items.add(CartItem(product: product, quantity: quantity));
    }
  }

  void removeItem(String productCode) {
    _items.removeWhere((item) => item.product.code == productCode);
  }

  void updateItemQuantity(String productCode, int newQuantity) {
    final item = _items.firstWhere((item) => item.product.code == productCode);
    if (newQuantity > 0) {
      item.quantity = newQuantity;
    } else {
      removeItem(productCode);
    }
  }

  void clearCart() {
    _items.clear();
  }

  // Lógica de cálculo de subtotal
  double getSubtotal() {
    return _items.fold(0.0, (sum, item) => sum + item.totalItemPrice);
  }

  // Lógica de cálculo total CON o SIN descuento (dependiendo del usuario)
  double getTotal({required bool applyDuocDiscount}) {
    double subtotal = getSubtotal();
    if (applyDuocDiscount) {
      // Aplicar el 20% de descuento de por vida para usuarios Duoc [cite: 26]
      return subtotal * 0.80; 
    }
    return subtotal;
  }
}