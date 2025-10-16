import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lyqx_store/components/custom_appbar.dart';
import 'package:lyqx_store/components/texts/body_text.dart';
import 'package:lyqx_store/components/wishlist_item_card.dart';
import 'package:lyqx_store/logic/cart/cart_cubit.dart';
import 'package:lyqx_store/logic/wishlist/wishlist_cubit.dart';
import 'package:lyqx_store/logic/wishlist/wishlist_state.dart';
import 'package:lyqx_store/services/di/injection.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Wishlist'),
      body: SizedBox(
        height: MediaQuery.sizeOf(context).height,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),

                child: BlocBuilder<WishlistCubit, WishlistState>(
                  builder: (context, state) {
                    if (state is WishlistUpdated) {
                      final wishlistItems = state.items;

                      if (wishlistItems.isEmpty) {
                        return Center(
                          child: BodyText(text: 'Your wishlist is empty'),
                        );
                      }
                      return ListView.builder(
                        itemBuilder: (context, index) => WishlistItemCard(
                          product: wishlistItems[index],
                          onAddToCart: () {
                            getIt<CartCubit>().addProduct(wishlistItems[index]);
                          },
                          onTapFavorite: () {
                            getIt<WishlistCubit>().removeProduct(
                              wishlistItems[index],
                            );
                          },
                          isFavorite: true,
                        ),
                        itemCount: wishlistItems.length,
                      );
                    }
                    return Center(
                      child: BodyText(text: 'Your wishlist is empty'),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
