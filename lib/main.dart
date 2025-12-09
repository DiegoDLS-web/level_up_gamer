// lib/main.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // <--- CORREGIDO: URI de paquete estándar

// Importaciones locales que deben ser relativas a la carpeta 'lib'
import 'package:level_up_gamer/models/product.dart';
import 'utils/theme_data.dart';

import 'view_models/catalog_view_model.dart';
import 'view_models/auth_view_model.dart';
import 'package:level_up_gamer/view_models/cart_view_model.dart';
import 'view_models/product_detail_view_model.dart'; 

import 'views/home/catalog_screen.dart';
import 'views/auth/register_screen.dart';
import 'views/cart/cart_screen.dart'; 
import 'views/profile/profile_screen.dart';
import 'views/misc/event_map_screen.dart';
import 'views/home/product_detail_screen.dart'; 

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CatalogViewModel()),
        ChangeNotifierProvider(create: (_) => AuthViewModel()), 
        ChangeNotifierProxyProvider<AuthViewModel, CartViewModel>(
          create: (context) => CartViewModel(context.read<AuthViewModel>()),
          update: (context, auth, cart) => CartViewModel(auth), 
        ),
        ChangeNotifierProvider(create: (_) => ProductDetailViewModel()), 
      ],
      child: const LevelUpGamerApp(),
    ),
  );
}

class LevelUpGamerApp extends StatelessWidget {
  const LevelUpGamerApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      title: 'Level-Up Gamer',
      debugShowCheckedModeBanner: false,
      theme: gamerTheme(), 
      
      home: Consumer<AuthViewModel>(
        builder: (context, auth, _) {
          return MaterialApp(
            title: 'Level-Up Gamer',
            debugShowCheckedModeBanner: false,
            theme: gamerTheme(), 
            initialRoute: auth.isAuthenticated ? '/catalog' : '/register',
            routes: {
              '/register': (context) => const RegisterScreen(), 
              '/catalog': (context) => const CatalogScreen(), 
              '/cart': (context) => const CartScreen(), 
              '/profile': (context) => const ProfileScreen(), 
              '/event-map': (context) => const EventMapScreen(), 
            },
            onGenerateRoute: (settings) {
              if (settings.name == '/product-detail') {
                final product = settings.arguments as Product;
                return MaterialPageRoute(
                  builder: (context) => ProductDetailScreen(product: product),
                );
              }
              return null;
            },
          );
        },
      ),
    );
  }
}