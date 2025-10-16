import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lyqx_store/components/custom_appbar.dart';
import 'package:lyqx_store/components/store_item_card.dart';
import 'package:lyqx_store/components/texts/title_text.dart';
import 'package:lyqx_store/data/enums/font_family_type.dart';
import 'package:lyqx_store/logic/products/products_cubit.dart';
import 'package:lyqx_store/logic/wishlist/wishlist_cubit.dart';
import 'package:lyqx_store/logic/wishlist/wishlist_state.dart';
import 'package:lyqx_store/services/di/injection.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Welcome, \nUsername'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: BlocBuilder<ProductsCubit, ProductsState>(
          builder: (context, state) {
            if (state is ProductLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is ProductsLoaded) {
              final products = state.products;

              return ListView.builder(
                padding: const EdgeInsets.only(top: 32),
                itemCount: products.length + 1, // +1 for the title
                itemBuilder: (context, index) {
                  if (index == 0) {
                    // First item is the title
                    return TitleText(
                      text: 'Fake Store',
                      fontFamilyType: FontFamilyType.urbanist,
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    );
                  }
                  // Offset index by 1 for the product list
                  final product = products[index - 1];

                  return BlocBuilder<WishlistCubit, WishlistState>(
                    builder: (context, state) {
                      final isInWishList = getIt<WishlistCubit>().isInWishlist(
                        product,
                      );
                      return StoreItemCard(
                        product: product,
                        onTapFavorite: () {
                          if (isInWishList) {
                            getIt<WishlistCubit>().removeProduct(product);
                            return;
                          }
                          getIt<WishlistCubit>().addProduct(product);
                        },
                        isFavorite: isInWishList,
                      );
                    },
                  );
                },
              );
            }
            // fallback empty state
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
