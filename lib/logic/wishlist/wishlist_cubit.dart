import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:lyqx_store/data/models/product.dart';
import 'package:lyqx_store/services/shared_preferences/shared_preferences_service.dart';
import 'wishlist_state.dart';

@lazySingleton
class WishlistCubit extends Cubit<WishlistState> {
  final SharedPreferencesService _prefsService;

  WishlistCubit(this._prefsService) : super(WishlistInitial()) {
    _loadWishlist();
  }

  final List<Product> _wishlist = [];

  List<Product> get wishlist => List.unmodifiable(_wishlist);

  /// Load wishlist from SharedPreferences
  void _loadWishlist() {
    final storedList = _prefsService.getWishlist();
    for (var jsonString in storedList) {
      try {
        final product = Product.fromJson(json.decode(jsonString));
        _wishlist.add(product);
      } catch (_) {
        // ignore invalid json
      }
    }
    emit(WishlistUpdated(items: List.unmodifiable(_wishlist)));
  }

  void _saveWishlist() {
    final jsonList = _wishlist.map((p) => json.encode(p.toJson())).toList();
    _prefsService.saveWishlist(jsonList);
  }

  void addProduct(Product product) {
    if (!_wishlist.any((p) => p.id == product.id)) {
      _wishlist.add(product);
      _saveWishlist();
      emit(WishlistUpdated(items: List.unmodifiable(_wishlist)));
    }
  }

  void removeProduct(Product product) {
    _wishlist.removeWhere((p) => p.id == product.id);
    _saveWishlist();
    emit(WishlistUpdated(items: List.unmodifiable(_wishlist)));
  }

  bool isInWishlist(Product product) {
    return _wishlist.any((p) => p.id == product.id);
  }

  void clearWishlist() {
    _wishlist.clear();
    _prefsService.clearWishlist();
    emit(WishlistUpdated(items: List.unmodifiable(_wishlist)));
  }
}
