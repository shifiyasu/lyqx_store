import 'package:lyqx_store/data/models/product.dart';

abstract class WishlistState {}

class WishlistInitial extends WishlistState {}

class WishlistUpdated extends WishlistState {
  final List<Product> items;

  WishlistUpdated({required this.items});
}
