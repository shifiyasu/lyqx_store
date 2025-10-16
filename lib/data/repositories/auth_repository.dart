import 'package:injectable/injectable.dart';
import 'package:lyqx_store/services/network/network_service.dart';

@lazySingleton
class AuthRepository {
  final NetworkService _network;

  AuthRepository(this._network);

  /// Logs in the user with username and password
  /// Returns a token string if successful
  Future<String> login({
    required String username,
    required String password,
  }) async {
    final response = await _network.post(
      url: 'auth/login',
      data: {'username': username, 'password': password},
    );

    if (response != null && response['token'] != null) {
      return response['token'] as String;
    }

    throw Exception('Invalid credentials');
  }
}
