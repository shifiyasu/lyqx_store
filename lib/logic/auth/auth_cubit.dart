import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:lyqx_store/data/repositories/auth_repository.dart';
import 'package:lyqx_store/services/shared_preferences/shared_preferences_service.dart';

part 'auth_state.dart';

@injectable
class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _repository;
  final SharedPreferencesService _prefs;

  AuthCubit(this._repository, this._prefs) : super(AuthInitial());

  /// Login user
  Future<bool> login({
    required String username,
    required String password,
  }) async {
    if (username.isEmpty || password.isEmpty) {
      emit(AuthError('Username and password cannot be empty'));
      return false;
    }

    emit(AuthLoading());

    try {
      final token = await _repository.login(
        username: username,
        password: password,
      );
      await _prefs.setAuthToken(token);
      emit(AuthSuccess(token: token));
      return true;
    } catch (e) {
      emit(AuthError(e.toString()));
      return false;
    }
  }

  /// Logout user
  Future<void> logout() async {
    emit(AuthLoading());

    try {
      await _prefs.clearAuthToken();
      emit(AuthLoggedOut());
    } catch (e) {
      emit(AuthError('Logout failed: ${e.toString()}'));
    }
  }

  /// Check if user is already logged in
  void checkLoginStatus() {
    final token = _prefs.getAuthToken();
    if (token != null && token.isNotEmpty) {
      emit(AuthLoggedIn());
    } else {
      emit(AuthLoggedOut());
    }
  }
}
