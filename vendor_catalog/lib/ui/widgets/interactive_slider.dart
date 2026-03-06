import 'package:flutter/material.dart';
import '../../models/product.dart';
import 'product_card.dart';

class InteractiveSlider extends StatefulWidget {
  final List<Product> products;
  final ValueChanged<Product> onAddToCart;

  const InteractiveSlider({
    Key? key,
    required this.products,
    required this.onAddToCart,
  }) : super(key: key);

  @override
  State<InteractiveSlider> createState() => _InteractiveSliderState();
}

class _InteractiveSliderState extends State<InteractiveSlider> {
  late PageController _pageController;
  final double _viewportFraction = 0.8;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: _viewportFraction);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.products.isEmpty) {
      return const Center(child: Text('No hay productos en esta categoría'));
    }

    return PageView.builder(
      controller: _pageController,
      itemCount: widget.products.length,
      itemBuilder: (context, index) {
        return AnimatedBuilder(
          animation: _pageController,
          builder: (context, child) {
            double value = 1.0;
            if (_pageController.position.haveDimensions) {
              value = _pageController.page! - index;
              // El valor matemático controla qué tanto encogemos la tarjeta lateral
              value = (1 - (value.abs() * 0.25)).clamp(0.0, 1.0);
            } else if (index != 0) {
              // Si no se han calculado aún las dimensiones, las páginas no iniciales son pequeñas.
              value = 0.75;
            }

            return Align(
              alignment: Alignment.center,
              child: SizedBox(
                height: Curves.easeOut.transform(value) * 450, // Altura base a escalar
                width: Curves.easeOut.transform(value) * 350,  // Anchura base a escalar
                child: child,
              ),
            );
          },
          child: ProductCard(
            product: widget.products[index],
            onAddToCart: () => widget.onAddToCart(widget.products[index]),
          ),
        );
      },
    );
  }
}
