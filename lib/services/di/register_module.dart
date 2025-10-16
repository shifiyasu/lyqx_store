import 'package:injectable/injectable.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lyqx_store/services/shared_preferences/shared_preferences_service.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  Dio get dio => Dio();

  @preResolve
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();

  @lazySingleton
  SharedPreferencesService sharedPreferencesService(SharedPreferences prefs) =>
      SharedPreferencesService(prefs);
}
