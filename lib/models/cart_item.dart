// lib/models/cart_item.dart

import 'product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  // Getter para calcular el precio total de este item (cantidad * precio unitario)
  double get totalItemPrice => product.priceCLP * quantity;

  // Método para aplicar el descuento del 20% de Duoc al precio total del ítem
  double get discountedTotalItemPrice {
    // Si el producto ya tuviera un precio con descuento, se manejaría aquí.
    // Por simplicidad, aplicaremos el 20% de descuento al total si el usuario es de Duoc
    return totalItemPrice * 0.80; // 20% de descuento = 80% del precio
  }
}