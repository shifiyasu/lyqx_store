import 'package:flutter/material.dart';
import 'package:lyqx_store/components/custom_appbar.dart';
import 'package:lyqx_store/components/wishlist_item_card.dart';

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

                child: ListView(
                  children: [
                    WishlistItemCard(
                      assetName: 'item_3',
                      title: '4 Your Eyez Only',
                      onAddToCart: () {},
                      onTapFavorite: () {},
                      price: 28.99,
                    ),
                    WishlistItemCard(
                      assetName: 'item_3',
                      title: '4 Your Eyez Only',
                      onAddToCart: () {},
                      onTapFavorite: () {},
                      price: 28.99,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
