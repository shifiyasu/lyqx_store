// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:lyqx_store/data/repositories/auth_repository.dart' as _i513;
import 'package:lyqx_store/data/repositories/product_repository.dart' as _i1031;
import 'package:lyqx_store/logic/auth/auth_cubit.dart' as _i584;
import 'package:lyqx_store/logic/cart/cart_cubit.dart' as _i237;
import 'package:lyqx_store/logic/products/products_cubit.dart' as _i865;
import 'package:lyqx_store/logic/wishlist/wishlist_cubit.dart' as _i46;
import 'package:lyqx_store/services/di/register_module.dart' as _i123;
import 'package:lyqx_store/services/network/network_impl_service.dart' as _i75;
import 'package:lyqx_store/services/network/network_service.dart' as _i59;
import 'package:lyqx_store/services/shared_preferences/shared_preferences_service.dart'
    as _i1060;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.sharedPreferences,
      preResolve: true,
    );
    gh.lazySingleton<_i237.CartCubit>(() => _i237.CartCubit());
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i1060.SharedPreferencesService>(
      () => registerModule.sharedPreferencesService(
        gh<_i460.SharedPreferences>(),
      ),
    );
    gh.lazySingleton<_i59.NetworkService>(
      () => _i75.NetworkImplService(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i1031.ProductRepository>(
      () => _i1031.ProductRepository(gh<_i59.NetworkService>()),
    );
    gh.lazySingleton<_i513.AuthRepository>(
      () => _i513.AuthRepository(gh<_i59.NetworkService>()),
    );
    gh.factory<_i865.ProductsCubit>(
      () => _i865.ProductsCubit(gh<_i1031.ProductRepository>()),
    );
    gh.lazySingleton<_i46.WishlistCubit>(
      () => _i46.WishlistCubit(gh<_i1060.SharedPreferencesService>()),
    );
    gh.factory<_i584.AuthCubit>(
      () => _i584.AuthCubit(
        gh<_i513.AuthRepository>(),
        gh<_i1060.SharedPreferencesService>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i123.RegisterModule {}
