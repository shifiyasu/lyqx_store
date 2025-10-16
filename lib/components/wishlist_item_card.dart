import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lyqx_store/components/custom_button.dart';
import 'package:lyqx_store/components/texts/body_text.dart';
import 'package:lyqx_store/data/enums/font_family_type.dart';
import 'package:lyqx_store/data/models/product.dart';

class WishlistItemCard extends StatelessWidget {
  final Product product;
  final bool isFavorite;
  final VoidCallback onTapFavorite;
  final VoidCallback onAddToCart;
  final Color? backgroundColor;

  const WishlistItemCard({
    super.key,
    required this.product,
    required this.onAddToCart,
    required this.onTapFavorite,
    this.isFavorite = false,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: (backgroundColor ?? const Color(0xFF1F2223)).withValues(
          alpha: 0.05,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 21),
            child: Image.network(
              product.image, // Use network image
              height: 70,
              width: 70,
              fit: BoxFit.cover,
            ),
          ),
          Flexible(
            child: Padding(
              padding: const EdgeInsets.only(right: 16, top: 12, bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            BodyText(
                              text: product.title,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              fontFamilyType: FontFamilyType.urbanist,
                            ),
                            const SizedBox(height: 4),
                            BodyText(
                              text: "\$${product.price.toStringAsFixed(2)}",
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              fontFamilyType: FontFamilyType.urbanist,
                              fontColor: Colors.black.withValues(alpha: 0.5),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      GestureDetector(
                        onTap: onTapFavorite,
                        child: SvgPicture.asset(
                          isFavorite
                              ? 'assets/icons/heart_filled.svg'
                              : 'assets/icons/heart_outline.svg',
                          height: 20,
                          width: 20,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  CustomButton(
                    label: 'Add to Cart',
                    onPressed: onAddToCart,
                    textColor: Colors.black,
                    backgroundColor: Colors.white,
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
