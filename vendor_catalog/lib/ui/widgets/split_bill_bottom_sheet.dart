import 'package:flutter/material.dart';

class SplitBillBottomSheet extends StatefulWidget {
  final double totalAmount;

  const SplitBillBottomSheet({
    Key? key,
    required this.totalAmount,
  }) : super(key: key);

  @override
  State<SplitBillBottomSheet> createState() => _SplitBillBottomSheetState();
}

class _SplitBillBottomSheetState extends State<SplitBillBottomSheet> {
  int _numberOfPeople = 2; // Por defecto empezamos dividiendo entre 2

  @override
  Widget build(BuildContext context) {
    // Calculamos el monto dividido
    final dividedAmount = widget.totalAmount / _numberOfPeople;

    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Dividir la Cuenta',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Total acumulado: \$${widget.totalAmount.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey[600]),
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: _numberOfPeople > 1
                    ? () => setState(() => _numberOfPeople--)
                    : null,
                icon: const Icon(Icons.remove_circle_outline),
                iconSize: 32,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 16),
              Column(
                children: [
                  Text(
                    '$_numberOfPeople',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const Text('personas', style: TextStyle(color: Colors.grey)),
                ],
              ),
              const SizedBox(width: 16),
              IconButton(
                onPressed: () => setState(() => _numberOfPeople++),
                icon: const Icon(Icons.add_circle_outline),
                iconSize: 32,
                color: Theme.of(context).colorScheme.primary,
              ),
            ],
          ),
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Cada uno paga:',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  '\$${dividedAmount.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(), // Cierra el bottom sheet
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Aceptar', style: TextStyle(fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }
}
