// lib/views/home/product_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../../models/product.dart';
import '../../models/review.dart';
import '../../utils/theme_data.dart';
import '../../view_models/product_detail_view_model.dart';
import '../../view_models/auth_view_model.dart';
import '../../view_models/cart_view_model.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    // Inicializa el ViewModel con el producto que se está viendo
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductDetailViewModel>().loadProductDetails(product);
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
        centerTitle: true,
      ),
      body: Consumer<ProductDetailViewModel>(
        builder: (context, detailViewModel, child) {
          // Usamos CustomScrollView para tener la AppBar fija y el contenido desplazable
          return CustomScrollView(
            slivers: [
              // Sección de Información del Producto
              SliverToBoxAdapter(
                child: _buildProductHeader(context, product),
              ),
              
              // Formulario para Dejar Reseña
              SliverToBoxAdapter(
                child: _ReviewForm(product: product),
              ),

              // Título de Reseñas
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    '💬 Reseñas de Clientes',
                    style: Theme.of(context).textTheme.headlineSmall!.copyWith(color: accentNeonGreen),
                  ),
                ),
              ),

              // Lista de Reseñas
              detailViewModel.isLoadingReviews
                  ? const SliverToBoxAdapter(
                      child: Center(child: Padding(
                        padding: EdgeInsets.all(20.0),
                        child: CircularProgressIndicator(color: accentBlue),
                      )),
                    )
                  : detailViewModel.reviews.isEmpty
                      ? SliverToBoxAdapter(
                          child: Center(child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Text('Aún no hay reseñas. ¡Sé el primero!', style: TextStyle(color: textLightGray)),
                          )),
                        )
                      : SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              return _ReviewTile(review: detailViewModel.reviews[index]);
                            },
                            childCount: detailViewModel.reviews.length,
                          ),
                        ),
            ],
          );
        },
      ),
    );
  }
  
  // Encabezado del Producto
  Widget _buildProductHeader(BuildContext context, Product product) {
    final cartViewModel = Provider.of<CartViewModel>(context, listen: false);
    
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Imagen/Icono
          Center(
            child: Icon(Icons.videogame_asset, size: 150, color: accentNeonGreen.withOpacity(0.7)),
          ),
          const SizedBox(height: 10),

          // Nombre y Precio
          Text(
            product.name,
            style: Theme.of(context).textTheme.displaySmall!.copyWith(color: textWhite, fontFamily: fontHeader),
          ),
          const SizedBox(height: 8),

          Text(
            product.formattedPrice,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(color: accentBlue, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),

          // Descripción
          Text(
            product.description,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: textLightGray),
          ),
          const SizedBox(height: 20),

          // Botón Añadir al Carrito
          ElevatedButton.icon(
            onPressed: () {
              cartViewModel.addItem(product);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${product.name} añadido al carrito!'), backgroundColor: accentNeonGreen),
              );
            },
            icon: const Icon(Icons.add_shopping_cart, color: primaryBlack),
            label: Text('AÑADIR AL CARRITO', style: Theme.of(context).textTheme.titleLarge!.copyWith(color: primaryBlack)),
            style: ElevatedButton.styleFrom(
              backgroundColor: accentNeonGreen,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
        ],
      ),
    );
  }
}

// Widget para el formulario de reseña
class _ReviewForm extends StatefulWidget {
  final Product product;
  const _ReviewForm({required this.product});

  @override
  State<_ReviewForm> createState() => __ReviewFormState();
}

class __ReviewFormState extends State<_ReviewForm> {
  final _commentController = TextEditingController();
  double _currentRating = 5.0;
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _submitReview(BuildContext context) async {
    final authViewModel = context.read<AuthViewModel>();
    final detailViewModel = context.read<ProductDetailViewModel>();

    if (!authViewModel.isAuthenticated || authViewModel.user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Debes iniciar sesión para dejar una reseña.')),
      );
      return;
    }
    
    if (_formKey.currentState!.validate()) {
      final newReview = Review(
        userId: authViewModel.user!.id,
        userName: authViewModel.user!.name,
        productId: widget.product.code,
        rating: _currentRating,
        comment: _commentController.text.trim(),
        date: DateTime.now(),
      );

      try {
        await detailViewModel.submitReview(newReview);
        _commentController.clear();
        setState(() => _currentRating = 5.0);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('¡Reseña enviada con éxito!'), backgroundColor: accentBlue),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al enviar reseña: ${e.toString()}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: primaryBlack,
          border: Border.all(color: accentBlue.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Dejar tu Reseña y Calificación',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(color: accentBlue, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              // Selector de Calificación
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Tu Calificación:', style: TextStyle(color: textLightGray)),
                  Row(
                    children: List.generate(5, (index) {
                      return IconButton(
                        icon: Icon(
                          index < _currentRating ? Icons.star : Icons.star_border,
                          color: Colors.amber,
                        ),
                        onPressed: () {
                          setState(() {
                            _currentRating = index + 1.0;
                          });
                        },
                      );
                    }),
                  ),
                  Text('${_currentRating.toStringAsFixed(1)} / 5.0', style: const TextStyle(color: textWhite)),
                ],
              ),
              const SizedBox(height: 15),

              // Campo de Comentario
              TextFormField(
                controller: _commentController,
                style: const TextStyle(color: textWhite),
                minLines: 2,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: 'Escribe tu comentario sobre el producto...',
                  hintStyle: TextStyle(color: textLightGray.withOpacity(0.6)),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.05),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: accentNeonGreen.withOpacity(0.5)),
                  ),
                ),
                validator: (value) => value!.isEmpty ? 'El comentario no puede estar vacío.' : null,
              ),
              const SizedBox(height: 20),

              // Botón de Envío
              ElevatedButton.icon(
                onPressed: () => _submitReview(context),
                icon: const Icon(Icons.send, color: primaryBlack),
                label: Text('ENVIAR RESEÑA', style: Theme.of(context).textTheme.titleLarge!.copyWith(color: primaryBlack, fontFamily: fontHeader)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentNeonGreen,
                  minimumSize: const Size(double.infinity, 45),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget para mostrar una reseña
class _ReviewTile extends StatelessWidget {
  final Review review;
  const _ReviewTile({required this.review});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  review.userName,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(color: accentBlue, fontWeight: FontWeight.bold),
                ),
                Text(
                  DateFormat('dd/MM/yyyy').format(review.date),
                  style: TextStyle(color: textLightGray, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 5),

            // Estrellas de Calificación
            Row(
              children: [
                ...List.generate(5, (index) {
                  return Icon(
                    index < review.rating ? Icons.star : Icons.star_border,
                    color: Colors.amber,
                    size: 18,
                  );
                }),
                const SizedBox(width: 5),
                Text('${review.rating.toStringAsFixed(1)} / 5.0', style: const TextStyle(color: textWhite)),
              ],
            ),
            const SizedBox(height: 8),
            
            // Comentario
            Text(
              review.comment,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}