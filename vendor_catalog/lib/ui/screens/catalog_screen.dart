import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/catalog_provider.dart';
import '../../providers/cart_provider.dart';
import '../widgets/category_bar.dart';
import '../widgets/interactive_slider.dart';
import '../widgets/split_bill_bottom_sheet.dart';

class CatalogScreen extends ConsumerStatefulWidget {
  const CatalogScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends ConsumerState<CatalogScreen> {
  String? _selectedCategoryId;

  @override
  Widget build(BuildContext context) {
    // 1. Escuchamos el estado general
    final categories = ref.watch(categoriesProvider);
    final cartOrder = ref.watch(cartProvider);

    // Seleccionar por defecto la primera categoría si no hay nada seleccionado
    if (_selectedCategoryId == null && categories.isNotEmpty) {
      _selectedCategoryId = categories.first.id;
    }

    // Obtenemos los productos para la categoría seleccionada
    final products = ref.watch(productsByCategoryProvider(_selectedCategoryId ?? ''));

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Catálogo'),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          // Indicador del carrito
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_bag_outlined, color: Colors.black87),
                onPressed: () => _showCartSummary(context, ref),
              ),
              if (cartOrder.items.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${cartOrder.items.fold(0, (sum, item) => sum + item.quantity)}',
                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 16),
          // I1: Integrar CategoryBar
          CategoryBar(
            categories: categories,
            selectedCategoryId: _selectedCategoryId ?? '',
            onCategorySelected: (categoryId) {
              setState(() {
                _selectedCategoryId = categoryId;
              });
            },
          ),
          const SizedBox(height: 24),
          // I1 e I2: Integrar InteractiveSlider y la acción del carrito
          Expanded(
            child: InteractiveSlider(
              products: products,
              onAddToCart: (product) {
                ref.read(cartProvider.notifier).addProduct(product);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${product.name} agregado a la cuenta'),
                    duration: const Duration(seconds: 1),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
      // Resumen inferior de la cuenta
      bottomNavigationBar: cartOrder.items.isNotEmpty 
        ? _buildBottomSummary(context, cartOrder.totalAmount)
        : null,
    );
  }

  // I3: Mostrar panel inferior rápido de cuenta
  Widget _buildBottomSummary(BuildContext context, double totalAmount) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, -4),
            blurRadius: 10,
          )
        ],
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Total Cuenta', style: TextStyle(color: Colors.grey)),
                Text(
                  '\$${totalAmount.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: () => _showSplitBillSheet(context, totalAmount),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Dividir Pago'),
            )
          ],
        ),
      ),
    );
  }

  // Modales
  void _showCartSummary(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        final order = ref.watch(cartProvider);
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
               Text('Cuenta Actual', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const Divider(),
              if (order.items.isEmpty)
                 const Padding(
                   padding: EdgeInsets.all(32.0),
                   child: Text('La cuenta está vacía'),
                 )
              else 
                Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: order.items.length,
                    itemBuilder: (context, index) {
                      final item = order.items[index];
                      return ListTile(
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(8)),
                          child: const Icon(Icons.fastfood, size: 20, color: Colors.grey),
                        ),
                        title: Text(item.product.name),
                        subtitle: Text('\$${item.product.price} x ${item.quantity}'),
                        trailing: Text(
                          '\$${item.subtotal.toStringAsFixed(2)}', 
                          style: const TextStyle(fontWeight: FontWeight.bold)
                        ),
                      );
                    },
                  ),
                ),
                if(order.items.isNotEmpty)
                  ElevatedButton(
                    onPressed: (){
                       ref.read(cartProvider.notifier).clearCart();
                       Navigator.pop(context);
                    }, 
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red[50]),
                    child: const Text('Limpiar Cuenta', style: TextStyle(color: Colors.red)),
                  )
            ],
          ),
        );
      }
    );
  }

  void _showSplitBillSheet(BuildContext context, double totalAmount) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => SplitBillBottomSheet(totalAmount: totalAmount),
    );
  }
}
