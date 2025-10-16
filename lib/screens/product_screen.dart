import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lyqx_store/components/custom_button.dart';
import 'package:lyqx_store/components/texts/body_text.dart';
import 'package:lyqx_store/components/texts/title_text.dart';
import 'package:lyqx_store/data/enums/font_family_type.dart';
import 'package:lyqx_store/logic/cart/cart_cubit.dart';
import 'package:lyqx_store/logic/wishlist/wishlist_cubit.dart';
import 'package:lyqx_store/logic/wishlist/wishlist_state.dart';
import 'package:lyqx_store/data/models/product.dart';
import 'package:lyqx_store/services/di/injection.dart';

class ProductScreen extends StatelessWidget {
  final Product product;

  static const routeName = '/product-screen';

  const ProductScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F7FA),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          BlocBuilder<WishlistCubit, WishlistState>(
            builder: (context, state) {
              final isFavorite =
                  state is WishlistUpdated && state.items.contains(product);
              return IconButton(
                onPressed: () {
                  if (isFavorite) {
                    getIt<WishlistCubit>().removeProduct(product);
                    return;
                  }
                  getIt<WishlistCubit>().addProduct(product);
                },
                icon: SvgPicture.asset(
                  isFavorite
                      ? 'assets/icons/heart_filled.svg'
                      : 'assets/icons/heart_outline.svg',
                  height: 16,
                  width: 16,
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          const Spacer(),
          Center(
            child: Image.network(
              product.image,
              height: 200,
              fit: BoxFit.contain,
            ),
          ),
          const Spacer(),
          _buildItemDescription(
            title: product.title,
            subtitle: product.category,
            rating: product.rating.rate,
            reviewCount: product.rating.count,
          ),
          _buildCartOption(product.price),
        ],
      ),
    );
  }

  Widget _buildItemDescription({
    required String title,
    required String subtitle,
    required double rating,
    required int reviewCount,
    Color backgroundColor = Colors.white,
  }) {
    return Container(
      color: backgroundColor,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleText(
            text: title,
            fontFamilyType: FontFamilyType.urbanist,
            fontWeight: FontWeight.w600,
            fontColor: Colors.black.withValues(alpha: .75),
          ),
          const SizedBox(height: 8),
          BodyText(
            text: subtitle,
            fontWeight: FontWeight.w600,
            fontColor: Colors.black.withValues(alpha: .5),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.star_rounded, size: 10),
              const SizedBox(width: 4),
              BodyText(
                text: rating.toStringAsFixed(1),
                fontWeight: FontWeight.w600,
                fontColor: const Color(0xFF303539),
                fontFamilyType: FontFamilyType.urbanist,
              ),
              const SizedBox(width: 4),
              BodyText(
                text: '$reviewCount Reviews',
                fontWeight: FontWeight.w600,
                fontColor: const Color(0xFFA6A6AA),
                fontFamilyType: FontFamilyType.urbanist,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCartOption(double price) {
    return Container(
      color: const Color(0xFFFFE8B2),
      padding: const EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 48),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BodyText(
                text: 'Price',
                fontSize: 12,
                fontFamilyType: FontFamilyType.inter,
                height: 1,
                fontWeight: FontWeight.w500,
                fontColor: Color(0xFF616161),
              ),
              TitleText(
                text: '\$${price.toStringAsFixed(2)}',
                fontFamilyType: FontFamilyType.lora,
                fontSize: 20,
                fontColor: const Color(0xFF3A3A3A),
              ),
              const SizedBox(height: 8),
            ],
          ),
          const SizedBox(width: 24),
          Flexible(
            child: CustomButton(
              label: 'Add to Cart',
              onPressed: () {
                getIt<CartCubit>().addProduct(product);
              },
            ),
          ),
        ],
      ),
    );
  }
}
