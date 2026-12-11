import 'package:material_ui/material_ui.dart';

import 'cart_state.dart';

class CartScope extends InheritedNotifier<CartState> {
  const CartScope({super.key, required CartState cart, required super.child})
    : super(notifier: cart);

  static CartState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<CartScope>();

    assert(scope != null, 'CartScope not found.');

    return scope!.notifier!;
  }

  static CartState read(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<CartScope>();

    assert(scope != null, 'CartScope not found.');

    return scope!.notifier!;
  }
}
