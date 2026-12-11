import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/product.dart';

class CartState extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  bool get isEmpty => _items.isEmpty;

  int get totalQuantity {
    return _items.fold(0, (total, item) => total + item.quantity);
  }

  double get totalPrice {
    return _items.fold(0.0, (total, item) => total + item.subtotal);
  }

  int quantityForProduct(String productId) {
    return _items
        .where((item) => item.product.id == productId)
        .fold(0, (total, item) => total + item.quantity);
  }

  bool addItem({
    required Product product,
    required String size,
    required String color,
  }) {
    if (!product.sizes.contains(size) || !product.colors.contains(color)) {
      return false;
    }

    if (quantityForProduct(product.id) >= product.stock) {
      return false;
    }

    final newItem = CartItem(product: product, size: size, color: color);

    final index = _items.indexWhere((item) => item.id == newItem.id);

    if (index >= 0) {
      final existingItem = _items[index];

      _items[index] = existingItem.copyWith(
        quantity: existingItem.quantity + 1,
      );
    } else {
      _items.add(newItem);
    }

    notifyListeners();

    return true;
  }

  bool increaseQuantity(String itemId) {
    final index = _items.indexWhere((item) => item.id == itemId);

    if (index == -1) return false;

    final item = _items[index];

    if (quantityForProduct(item.product.id) >= item.product.stock) {
      return false;
    }

    _items[index] = item.copyWith(quantity: item.quantity + 1);

    notifyListeners();

    return true;
  }

  void decreaseQuantity(String itemId) {
    final index = _items.indexWhere((item) => item.id == itemId);

    if (index == -1) return;

    final item = _items[index];

    if (item.quantity > 1) {
      _items[index] = item.copyWith(quantity: item.quantity - 1);
    } else {
      _items.removeAt(index);
    }

    notifyListeners();
  }

  void removeItem(String itemId) {
    _items.removeWhere((item) => item.id == itemId);

    notifyListeners();
  }

  void clear() {
    _items.clear();

    notifyListeners();
  }
}
