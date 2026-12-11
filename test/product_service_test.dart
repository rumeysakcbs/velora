import 'package:flutter_test/flutter_test.dart';
import 'package:velora/services/product_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Loads products from local JSON', () async {
    final products = await ProductService.loadProducts();

    expect(products.length, 6);
    expect(products.first.id, 'VL001');
    expect(products.first.name, 'Linen Tailored Blazer');
    expect(products.first.price, 3499.90);
    expect(products.first.isInStock, isTrue);
  });

  test('Product IDs are unique', () async {
    final products = await ProductService.loadProducts();
    final ids = products.map((product) => product.id).toSet();

    expect(ids.length, products.length);
  });

  test('Featured products are available', () async {
    final products = await ProductService.loadProducts();

    final featuredProducts = products
        .where((product) => product.isFeatured)
        .toList();

    expect(featuredProducts.length, 4);
  });
}
