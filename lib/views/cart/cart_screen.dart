// lib/views/cart/cart_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart'; // <- IMPORTACIÓN CRÍTICA (Soluciona NumberFormat)
import '../../models/cart_item.dart';
import '../../utils/theme_data.dart';
import '../../view_models/cart_view_model.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartViewModel = Provider.of<CartViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('🛒 Tu Carrito Level-Up'),
        centerTitle: true,
      ),
      body: cartViewModel.itemCount == 0
          ? Center(
              child: Text(
                '¡Tu carrito está vacío, Level-Up! ¡Añade equipo!',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(color: textLightGray),
                textAlign: TextAlign.center,
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartViewModel.itemCount,
                    itemBuilder: (context, index) {
                      final item = cartViewModel.items[index];
                      return _CartItemTile(item: item, cartViewModel: cartViewModel);
                    },
                  ),
                ),
                _CartSummary(cartViewModel: cartViewModel),
              ],
            ),
    );
  }
}

// Widget para cada ítem del carrito
class _CartItemTile extends StatelessWidget {
  final CartItem item;
  final CartViewModel cartViewModel;

  const _CartItemTile({required this.item, required this.cartViewModel});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white.withOpacity(0.05),
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        leading: Icon(_getCategoryIcon(item.product.category), color: accentNeonGreen, size: 40),
        title: Text(item.product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(
          'Precio Unitario: ${item.product.formattedPrice}',
          style: TextStyle(color: textLightGray),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Botón para restar cantidad
            IconButton(
              icon: Icon(Icons.remove_circle_outline, color: accentBlue),
              onPressed: () {
                cartViewModel.updateQuantity(item.product.code, item.quantity - 1);
              },
            ),
            // Cantidad
            Text(item.quantity.toString(), style: const TextStyle(fontSize: 16)),
            // Botón para sumar cantidad
            IconButton(
              icon: Icon(Icons.add_circle_outline, color: accentBlue),
              onPressed: () {
                cartViewModel.updateQuantity(item.product.code, item.quantity + 1);
              },
            ),
            // Botón para eliminar completamente
            IconButton(
              icon: Icon(Icons.delete_forever, color: Colors.redAccent),
              onPressed: () {
                cartViewModel.removeItem(item.product.code);
              },
            ),
          ],
        ),
      ),
    );
  }

  // Función auxiliar de iconos (copiada de CatalogScreen)
  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Juegos de Mesa': return Icons.casino;
      case 'Accesorios': return Icons.headset;
      case 'Consolas': return Icons.videogame_asset;
      case 'Computadores Gamers': return Icons.computer;
      case 'Sillas Gamers': return Icons.chair;
      case 'Mouse': return Icons.mouse;
      case 'Mousepad': return Icons.crop_square;
      case 'Poleras Personalizadas': return Icons.checkroom; // <- CORREGIDO: Soluciona error 'tshirt'
      default: return Icons.category;
    }
  }
}

// Widget de resumen de totales
class _CartSummary extends StatelessWidget {
  final CartViewModel cartViewModel;

  const _CartSummary({required this.cartViewModel});

  String formatPrice(double price) {
    // NumberFormat es provisto por 'package:intl/intl.dart'
    final currencyFormatter =
        NumberFormat.currency(locale: 'es_CL', symbol: '\$', decimalDigits: 0);
    return currencyFormatter.format(price);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        border: Border(top: BorderSide(color: accentNeonGreen, width: 2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Subtotal
          _buildSummaryRow('Subtotal:', formatPrice(cartViewModel.subtotal)),
          
          // Descuento Duoc (solo si aplica)
          if (cartViewModel.shouldApplyDuocDiscount)
            _buildSummaryRow(
              'Descuento Duoc (20%):',
              '- ${formatPrice(cartViewModel.discountAmount)}',
              color: accentNeonGreen,
            ),
          
          const Divider(color: textLightGray),
          
          // Total final
          _buildSummaryRow(
            'TOTAL A PAGAR:', 
            formatPrice(cartViewModel.total), 
            isTotal: true,
          ),
          
          const SizedBox(height: 15),
          
          // Botón de Comprar (Checkout)
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: accentBlue,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: cartViewModel.itemCount > 0 ? () {
              // Lógica de pago y navegación a confirmación
              cartViewModel.clearCart(); 
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Simulación de Pago Exitosa. ¡Gracias por tu compra!')),
              );
              Navigator.of(context).pop(); // Vuelve al catálogo
            } : null,
            child: Text(
              'PROCEDER AL PAGO',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                fontWeight: FontWeight.bold,
                fontFamily: fontHeader,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {Color color = textWhite, bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: isTotal ? accentBlue : textWhite,
              fontSize: isTotal ? 18 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: isTotal ? 18 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}