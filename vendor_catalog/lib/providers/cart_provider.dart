import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/order.dart';
import '../models/order_item.dart';
import '../models/product.dart';

// S2 y S3: Implementar el manejador de la cuenta (CartProvider) y División de Cuenta

class CartNotifier extends Notifier<Order> {
  @override
  Order build() {
    // Inicializa la orden vacía. 
    // Fase 2: El tableId es opcional y actualmente nulo.
    return const Order(
      id: 'ORD-001', 
      tableId: null, 
      items: [],
      status: OrderStatus.pending,
    );
  }

  // Agregar producto al carrito
  void addProduct(Product product) {
    final items = List<OrderItem>.from(state.items);
    final index = items.indexWhere((item) => item.product.id == product.id);

    if (index != -1) {
      // Si el producto ya existe, incrementamos la cantidad
      items[index] = items[index].copyWith(quantity: items[index].quantity + 1);
    } else {
      // Si no existe, lo agregamos como nuevo ítem
      items.add(OrderItem(product: product, quantity: 1));
    }

    // Actualizamos el estado, el totalAmount es calculado dinámicamente en el modelo
    state = state.copyWith(items: items);
  }

  // Actualizar la cantidad de un producto (sumar o restar)
  void updateQuantity(String productId, int newQuantity) {
    if (newQuantity <= 0) {
      removeProduct(productId);
      return;
    }

    final items = List<OrderItem>.from(state.items);
    final index = items.indexWhere((item) => item.product.id == productId);

    if (index != -1) {
      items[index] = items[index].copyWith(quantity: newQuantity);
      state = state.copyWith(items: items);
    }
  }

  // Eliminar un producto por completo del carrito
  void removeProduct(String productId) {
    final items = state.items.where((item) => item.product.id != productId).toList();
    state = state.copyWith(items: items);
  }

  // Limpiar el carrito
  void clearCart() {
    state = state.copyWith(items: []);
  }

  // S3: División de Cuenta
  // Toma el total acumulado de la orden actual y lo divide entre N personas.
  double splitBill(int numberOfPeople) {
    if (numberOfPeople <= 0) return 0.0;
    return state.totalAmount / numberOfPeople;
  }
}

// Provider global para acceder al carrito
final cartProvider = NotifierProvider<CartNotifier, Order>(() {
  return CartNotifier();
});
