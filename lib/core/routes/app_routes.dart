import 'package:material_ui/material_ui.dart';

import '../../models/product.dart';
import '../../screens/product_detail_screen.dart';
import '../../screens/cart_screen.dart';

class AppRoutes {
  AppRoutes._();

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case ProductDetailScreen.routeName:
        final arguments = settings.arguments;

        if (arguments is Product) {
          return MaterialPageRoute(
            settings: settings,
            builder: (context) => ProductDetailScreen(product: arguments),
          );
        }

        return MaterialPageRoute(
          builder: (context) => const Scaffold(
            body: Center(child: Text('Invalid product information.')),
          ),
        );

      case CartScreen.routeName:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const CartScreen(),
        );

      default:
        return MaterialPageRoute(
          builder: (context) =>
              const Scaffold(body: Center(child: Text('Page not found.'))),
        );
    }
  }
}
