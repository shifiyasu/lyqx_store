part of 'cart_cubit.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class CartUpdated extends CartState {
  final List<CartItem> items;
  final double totalPrice;

  CartUpdated({required this.items})
    : totalPrice = items.fold(
        0,
        (sum, item) => sum + item.product.price * item.quantity,
      );
}
