import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import '../core/utils/price_formatter.dart';
import '../state/cart_scope.dart';
import '../widgets/cart_item_card.dart';

class CartScreen extends StatelessWidget {
  static const String routeName = '/cart';

  const CartScreen({super.key});

  Future<void> _checkout(BuildContext context) async {
    final cart = CartScope.read(context);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Complete order'),
          content: Text(
            'Your order total is '
            '${PriceFormatter.format(cart.totalPrice)}.'
            '\n\nThis is a demo checkout. '
            'No payment will be processed.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('CANCEL'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('CONFIRM'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) return;

    cart.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Your demo order has been completed.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = CartScope.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SHOPPING BAG',
          style: TextStyle(fontSize: 18, letterSpacing: 3),
        ),
      ),

      body: SafeArea(
        child: cart.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.shopping_bag_outlined,
                        size: 72,
                        color: AppColors.taupe,
                      ),

                      const SizedBox(height: 24),

                      Text(
                        'Your bag is empty',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),

                      const SizedBox(height: 12),

                      const Text(
                        'Discover timeless pieces '
                        'for your wardrobe.',
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 28),

                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text('CONTINUE SHOPPING'),
                      ),
                    ],
                  ),
                ),
              )
            : Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '${cart.totalQuantity} items',
                        style: const TextStyle(color: AppColors.muted),
                      ),
                    ),
                  ),

                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: cart.items.length,
                      separatorBuilder: (context, index) => const Divider(),
                      itemBuilder: (context, index) {
                        final item = cart.items[index];

                        return CartItemCard(
                          item: item,
                          onIncrease: () {
                            final added = cart.increaseQuantity(item.id);

                            if (!added) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Stock limit reached.'),
                                ),
                              );
                            }
                          },
                          onDecrease: () {
                            cart.decreaseQuantity(item.id);
                          },
                          onRemove: () {
                            cart.removeItem(item.id);
                          },
                        );
                      },
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: AppColors.white,
                      border: Border(top: BorderSide(color: AppColors.border)),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Subtotal',
                              style: TextStyle(fontSize: 16),
                            ),

                            Text(
                              PriceFormatter.format(cart.totalPrice),
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          'Demo store — no real payments.',
                          style: TextStyle(
                            color: AppColors.muted,
                            fontSize: 12,
                          ),
                        ),

                        const SizedBox(height: 20),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => _checkout(context),
                            child: const Text('CHECKOUT'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
