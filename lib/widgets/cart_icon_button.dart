import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import '../screens/cart_screen.dart';
import '../state/cart_scope.dart';

class CartIconButton extends StatelessWidget {
  const CartIconButton({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = CartScope.of(context);

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: IconButton(
        tooltip: 'Shopping bag',
        onPressed: () {
          Navigator.pushNamed(context, CartScreen.routeName);
        },
        icon: Stack(
          clipBehavior: Clip.none,
          children: [
            const Icon(Icons.shopping_bag_outlined, size: 26),

            if (cart.totalQuantity > 0)
              Positioned(
                top: -7,
                right: -8,
                child: Container(
                  constraints: const BoxConstraints(
                    minWidth: 18,
                    minHeight: 18,
                  ),
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    color: AppColors.charcoal,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    cart.totalQuantity > 99 ? '99+' : '${cart.totalQuantity}',
                    style: const TextStyle(color: AppColors.white, fontSize: 9),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
