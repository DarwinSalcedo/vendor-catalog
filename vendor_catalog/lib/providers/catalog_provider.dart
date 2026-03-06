import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/category.dart';
import '../models/product.dart';

// S1: Configurar provider principal para listar categorías y el catálogo de productos.

final categoriesProvider = Provider<List<Category>>((ref) {
  return const [
    Category(id: 'c1', name: 'Bebidas con Alcohol'),
    Category(id: 'c2', name: 'Cafés'),
    Category(id: 'c3', name: 'Té'),
    Category(id: 'c4', name: 'Bebidas Especiales'),
    Category(id: 'c5', name: 'Platos'),
  ];
});

final productsProvider = Provider<List<Product>>((ref) {
  return const [
    Product(
      id: 'p1', 
      name: 'Cerveza Artesanal', 
      description: 'IPA local con notas cítricas', 
      price: 5.0, 
      imageUrl: 'assets/images/beer.png', 
      categoryId: 'c1'
    ),
    Product(
      id: 'p2', 
      name: 'Vino Tinto', 
      description: 'Copa de Malbec reserva', 
      price: 6.0, 
      imageUrl: 'assets/images/wine.png', 
      categoryId: 'c1'
    ),
    Product(
      id: 'p3', 
      name: 'Espresso', 
      description: 'Doble shot de café de especialidad', 
      price: 3.0, 
      imageUrl: 'assets/images/espresso.png', 
      categoryId: 'c2'
    ),
    Product(
      id: 'p4', 
      name: 'Latte Macchiato', 
      description: 'Con leche espumada y un toque de vainilla', 
      price: 4.5, 
      imageUrl: 'assets/images/latte.png', 
      categoryId: 'c2'
    ),
    Product(
      id: 'p5', 
      name: 'Té Matcha', 
      description: 'Té verde en polvo preparado de forma tradicional', 
      price: 3.5, 
      imageUrl: 'assets/images/matcha.png', 
      categoryId: 'c3'
    ),
    Product(
      id: 'p6', 
      name: 'Hamburguesa Clásica', 
      description: 'Doble carne, cheddar, bacon y salsa especial', 
      price: 12.0, 
      imageUrl: 'assets/images/burger.png', 
      categoryId: 'c5'
    ),
  ];
});

// Helper para filtrar productos por categoría
final productsByCategoryProvider = Provider.family<List<Product>, String>((ref, categoryId) {
  final products = ref.watch(productsProvider);
  return products.where((product) => product.categoryId == categoryId).toList();
});
