// lib/services/product_service.dart

import '../models/product.dart';

class ProductService {
  static List<Product> getCatalog() {
    return [
      Product(code: 'JM001', category: 'Juegos de Mesa', name: 'Catan', priceCLP: 29990.0, description: 'Un clásico juego de estrategia...'),
      Product(code: 'JM002', category: 'Juegos de Mesa', name: 'Carcassonne', priceCLP: 24990.0, description: 'Un juego de colocación de fichas...'),
      Product(code: 'AC001', category: 'Accesorios', name: 'Controlador Inalámbrico Xbox Series X', priceCLP: 59990.0, description: 'Ofrece una experiencia de juego cómoda...'),
      Product(code: 'AC002', category: 'Accesorios', name: 'Auriculares Gamer HyperX Cloud II', priceCLP: 79990.0, description: 'Proporcionan un sonido envolvente...'),
      Product(code: 'CO001', category: 'Consolas', name: 'PlayStation 5', priceCLP: 549990.0, description: 'La consola de última generación...'),
      Product(code: 'CG001', category: 'Computadores Gamers', name: 'PC Gamer ASUS ROG Strix', priceCLP: 1299990.0, description: 'Un potente equipo diseñado...'),
      Product(code: 'SG001', category: 'Sillas Gamers', name: 'Silla Gamer Secretlab Titan', priceCLP: 349990.0, description: 'Diseñada para el máximo confort...'),
      Product(code: 'MS001', category: 'Mouse', name: 'Mouse Gamer Logitech G502 HERO', priceCLP: 49990.0, description: 'Con sensor de alta precisión...'),
      Product(code: 'MP001', category: 'Mousepad', name: 'Mousepad Razer Goliathus Extended Chroma', priceCLP: 29990.0, description: 'Ofrece un área de juego amplia...'),
      Product(code: 'PP001', category: 'Poleras Personalizadas', name: 'Polera Gamer Personalizada "Level-Up"', priceCLP: 14990.0, description: 'Una camiseta cómoda y estilizada...'),
    ];
  }
}