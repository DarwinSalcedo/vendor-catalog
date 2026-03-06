import 'product.dart';

class OrderItem {
  final Product product;
  final int quantity;

  double get subtotal => product.price * quantity;

  const OrderItem({
    required this.product,
    this.quantity = 1,
  });

  OrderItem copyWith({
    Product? product,
    int? quantity,
  }) {
    return OrderItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }
}
