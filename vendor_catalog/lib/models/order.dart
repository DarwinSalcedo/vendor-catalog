import 'order_item.dart';

enum OrderStatus { pending, preparing, ready, served, paid, cancelled }

class Order {
  final String id;
  final String? tableId;
  final List<OrderItem> items;
  final OrderStatus status;

  double get totalAmount => items.fold(0, (sum, item) => sum + item.subtotal);

  const Order({
    required this.id,
    this.tableId,
    required this.items,
    this.status = OrderStatus.pending,
  });

  Order copyWith({
    String? id,
    String? tableId,
    List<OrderItem>? items,
    OrderStatus? status,
  }) {
    return Order(
      id: id ?? this.id,
      tableId: tableId ?? this.tableId,
      items: items ?? this.items,
      status: status ?? this.status,
    );
  }
}
