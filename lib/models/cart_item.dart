import 'product.dart';

class CartItem {
  final Product product;
  final String size;
  final String color;
  final int quantity;

  const CartItem({
    required this.product,
    required this.size,
    required this.color,
    this.quantity = 1,
  });

  String get id => '${product.id}-$size-$color';

  double get subtotal => product.price * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      product: product,
      size: size,
      color: color,
      quantity: quantity ?? this.quantity,
    );
  }
}
