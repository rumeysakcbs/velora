import 'package:flutter_test/flutter_test.dart';
import 'package:velora/models/product.dart';
import 'package:velora/state/cart_state.dart';

void main() {
  late CartState cart;

  const product = Product(
    id: 'VL001',
    name: 'Linen Tailored Blazer',
    description: 'Test product',
    category: 'Outerwear',
    price: 3499.90,
    image: 'assets/images/products/linen_blazer.jpg',
    sizes: ['S', 'M', 'L'],
    colors: ['#D8CDBF', '#242424'],
    stock: 3,
  );

  setUp(() {
    cart = CartState();
  });

  tearDown(() {
    cart.dispose();
  });

  test('Cart is initially empty', () {
    expect(cart.isEmpty, isTrue);
    expect(cart.totalQuantity, 0);
    expect(cart.totalPrice, 0);
  });

  test('Adds a product to the cart', () {
    final added = cart.addItem(product: product, size: 'S', color: '#D8CDBF');

    expect(added, isTrue);
    expect(cart.items.length, 1);
    expect(cart.totalQuantity, 1);
    expect(cart.totalPrice, closeTo(3499.90, 0.001));
  });

  test('Same variant increases quantity', () {
    for (var i = 0; i < 2; i++) {
      cart.addItem(product: product, size: 'S', color: '#D8CDBF');
    }

    expect(cart.items.length, 1);
    expect(cart.items.first.quantity, 2);
    expect(cart.totalPrice, closeTo(6999.80, 0.001));
  });

  test('Different sizes create separate cart items', () {
    cart.addItem(product: product, size: 'S', color: '#D8CDBF');

    cart.addItem(product: product, size: 'M', color: '#D8CDBF');

    expect(cart.items.length, 2);
    expect(cart.totalQuantity, 2);
  });

  test('Stock limit is respected across variants', () {
    for (var i = 0; i < 3; i++) {
      cart.addItem(product: product, size: 'S', color: '#D8CDBF');
    }

    final added = cart.addItem(product: product, size: 'M', color: '#242424');

    expect(added, isFalse);
    expect(cart.totalQuantity, 3);
  });

  test('Decreasing last unit removes the item', () {
    cart.addItem(product: product, size: 'S', color: '#D8CDBF');

    cart.decreaseQuantity(cart.items.first.id);

    expect(cart.isEmpty, isTrue);
  });

  test('Clears all cart items', () {
    cart.addItem(product: product, size: 'S', color: '#D8CDBF');

    cart.clear();

    expect(cart.isEmpty, isTrue);
    expect(cart.totalQuantity, 0);
    expect(cart.totalPrice, 0);
  });
}
