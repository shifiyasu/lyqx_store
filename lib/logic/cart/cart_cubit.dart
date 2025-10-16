// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:lyqx_store/data/models/cart_item.dart';
import 'package:lyqx_store/data/models/product.dart';

part 'cart_state.dart';

@LazySingleton()
class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  double get totalPrice =>
      _items.fold(0, (sum, item) => sum + item.product.price * item.quantity);

  /// Add product to cart (default increment behavior)
  void addProduct(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      incrementProduct(product);
    } else {
      _items.add(CartItem(product: product, quantity: 1));
      emit(CartUpdated(items: List.unmodifiable(_items)));
    }
  }

  /// Increment quantity of a product
  void incrementProduct(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      final currentItem = _items[index];
      _items[index] = currentItem.copyWith(quantity: currentItem.quantity + 1);
      emit(CartUpdated(items: List.unmodifiable(_items)));
    }
  }

  /// Decrement quantity of a product
  void decrementProduct(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      final currentItem = _items[index];
      if (currentItem.quantity > 1) {
        _items[index] = currentItem.copyWith(
          quantity: currentItem.quantity - 1,
        );
      } else {
        _items.removeAt(index);
      }
      emit(CartUpdated(items: List.unmodifiable(_items)));
    }
  }

  /// Remove product completely from cart
  void removeProduct(Product product) {
    _items.removeWhere((item) => item.product.id == product.id);
    emit(CartUpdated(items: List.unmodifiable(_items)));
  }

  /// Clear the cart
  void clearCart() {
    _items.clear();
    emit(CartUpdated(items: List.unmodifiable(_items)));
  }
}
