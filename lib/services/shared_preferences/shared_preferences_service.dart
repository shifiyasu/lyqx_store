import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  final SharedPreferences _prefs;
  SharedPreferencesService(this._prefs);

  // Existing auth token methods
  String? getAuthToken() => _prefs.getString('auth_token');
  Future<void> setAuthToken(String token) async =>
      await _prefs.setString('auth_token', token);
  Future<void> clearAuthToken() async => await _prefs.remove('auth_token');

  // Wishlist persistence
  List<String> getWishlist() => _prefs.getStringList('wishlist') ?? [];

  Future<void> saveWishlist(List<String> productIds) async {
    await _prefs.setStringList('wishlist', productIds);
  }

  Future<void> clearWishlist() async {
    await _prefs.remove('wishlist');
  }
}
