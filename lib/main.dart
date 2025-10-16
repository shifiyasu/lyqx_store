import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lyqx_store/logic/auth/auth_cubit.dart';
import 'package:lyqx_store/logic/cart/cart_cubit.dart';
import 'package:lyqx_store/logic/products/products_cubit.dart';
import 'package:lyqx_store/logic/wishlist/wishlist_cubit.dart';
import 'package:lyqx_store/config/router.dart';
import 'package:lyqx_store/services/di/injection.dart';
import 'package:lyqx_store/config/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<AuthCubit>()..checkLoginStatus(),
          lazy: false,
        ),
        BlocProvider(
          create: (_) => getIt<ProductsCubit>()..fetchProducts(),
          lazy: false,
        ),
        BlocProvider(create: (_) => getIt<WishlistCubit>()),
        BlocProvider(create: (_) => getIt<CartCubit>()),
      ],
      child: MaterialApp.router(
        title: 'LYQX Store',
        theme: DefaultThemeConfig.defaultTheme,
        routerConfig: router,
      ),
    );
  }
}
