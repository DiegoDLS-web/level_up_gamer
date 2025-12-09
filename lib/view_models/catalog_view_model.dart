// lib/view_models/catalog_view_model.dart

import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/product_service.dart';

class CatalogViewModel with ChangeNotifier {
  List<Product> _products = [];
  List<Product> get products => _products;

  CatalogViewModel() {
    fetchCatalog();
  }

  void fetchCatalog() {
    _products = ProductService.getCatalog();
    notifyListeners();
  }
  
  // Lógica de filtrado a implementar
  void applyFilter(String category) {
    // ...
    notifyListeners();
  }
}