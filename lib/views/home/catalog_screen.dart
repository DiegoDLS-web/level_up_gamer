// lib/views/home/catalog_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/product.dart';
import '../../utils/theme_data.dart'; 
import '../../utils/launcher_utils.dart'; // Importar utilidad (para error 1)
import '../../view_models/catalog_view_model.dart';
import '../../view_models/cart_view_model.dart'; 

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final catalog = Provider.of<CatalogViewModel>(context);
    final cart = Provider.of<CartViewModel>(context);

    return Scaffold(
      // Botón Flotante para Soporte WhatsApp (Requerimiento)
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          launchWhatsAppSupport( // <- Este error se soluciona al crear launcher_utils.dart
            message: 'Hola, necesito soporte técnico para un producto Level-Up Gamer.',
          );
        },
        icon: const Icon(Icons.support_agent, color: primaryBlack),
        label: const Text('Soporte Chat', style: TextStyle(color: primaryBlack)),
        backgroundColor: accentNeonGreen,
      ),

      // AppBar de diseño Gamer
      appBar: AppBar(
        title: const Text('LEVEL-UP GAMER'),
        actions: [
          // Botón del Mapa de Eventos (Requerimiento)
          IconButton(
            icon: const Icon(Icons.map, color: accentBlue),
            onPressed: () {
              Navigator.pushNamed(context, '/event-map');
            },
          ),
          
          // Icono para ir al Carrito
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart, color: accentNeonGreen),
                onPressed: () {
                  Navigator.pushNamed(context, '/cart');
                },
              ),
              if (cart.itemCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      cart.itemCount.toString(),
                      style: const TextStyle(
                        color: textWhite,
                        fontSize: 10,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          // Icono para Perfil y Gamificación
          IconButton(
            icon: const Icon(Icons.person, color: accentBlue),
            onPressed: () {
              Navigator.pushNamed(context, '/profile');
            },
          ),
        ],
      ),
      
      // Cuerpo principal con el catálogo de productos
      body: CustomScrollView(
        slivers: [
          // Sección de Filtros Avanzados (Requerimiento)
          SliverToBoxAdapter(
            child: _buildFilterBar(context),
          ),

          // Título de la sección
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                '🎮 Productos Destacados',
                style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                  color: accentNeonGreen, 
                  fontFamily: fontHeader
                ),
              ),
            ),
          ),

          // Grid de Productos
          SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // 2 columnas
              childAspectRatio: 0.7, // Proporción para que la tarjeta sea más alta
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return ProductCard(product: catalog.products[index]);
              },
              childCount: catalog.products.length,
            ),
          ),
        ],
      ),
    );
  }

  // Widget para simular la barra de filtros
  Widget _buildFilterBar(BuildContext context) {
    // Obtener las categorías únicas de los productos
    final categories = Provider.of<CatalogViewModel>(context, listen: false)
        .products
        .map((p) => p.category)
        .toSet()
        .toList();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        children: [
          // Botón para mostrar todos
          _buildFilterChip('Todo', context, Colors.white), 
          ...categories.map((category) => _buildFilterChip(category, context, accentBlue)).toList(),
        ],
      ),
    );
  }
  
  // Widget para el chip de filtro
  Widget _buildFilterChip(String label, BuildContext context, Color color) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Chip(
        label: Text(label, style: const TextStyle(color: primaryBlack, fontWeight: FontWeight.bold)),
        backgroundColor: color,
        onDeleted: null, 
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}

// Widget de Tarjeta de Producto Individual
class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // NAVEGACIÓN ACTUALIZADA: Navegar a la pantalla de detalle del producto pasando el objeto 'product'
        Navigator.pushNamed(context, '/product-detail', arguments: product);
      },
      child: Container(
        margin: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          color: primaryBlack, 
          border: Border.all(color: accentBlue.withOpacity(0.5)), 
          borderRadius: BorderRadius.circular(15.0),
          boxShadow: [
            BoxShadow(
              color: accentNeonGreen.withOpacity(0.1),
              blurRadius: 5,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagen del Producto (Placeholder)
            Expanded(
              child: Center(
                child: Icon(
                  _getCategoryIcon(product.category),
                  size: 80,
                  color: accentNeonGreen,
                ),
              ),
            ),
            
            // Contenido del Producto
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nombre del producto (usando la fuente del encabezado)
                  Text(
                    product.name,
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      color: textWhite,
                      fontFamily: fontHeader,
                      fontSize: 16,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),

                  // Categoría (texto secundario)
                  Text(
                    product.category,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: textLightGray,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Precio
                  Text(
                    product.formattedPrice,
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      color: accentBlue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Botón de Agregar al Carrito
            Align(
              alignment: Alignment.bottomRight,
              child: InkWell( 
                onTap: () {
                  // Lógica para añadir al carrito
                  Provider.of<CartViewModel>(context, listen: false).addItem(product);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${product.name} añadido al carrito!'),
                      backgroundColor: accentNeonGreen,
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: accentNeonGreen,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(15),
                      bottomRight: Radius.circular(15),
                    ),
                  ),
                  child: const Icon(
                    Icons.add_shopping_cart,
                    color: primaryBlack,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Función auxiliar para iconos de categoría
  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Juegos de Mesa':
        return Icons.casino;
      case 'Accesorios':
        return Icons.headset;
      case 'Consolas':
        return Icons.videogame_asset;
      case 'Computadores Gamers':
        return Icons.computer;
      case 'Sillas Gamers':
        return Icons.chair;
      case 'Mouse':
        return Icons.mouse;
      case 'Mousepad':
        return Icons.crop_square;
      case 'Poleras Personalizadas':
        return Icons.checkroom; // <- CORREGIDO: Soluciona error 'tshirt'
      default:
        return Icons.category;
    }
  }
}