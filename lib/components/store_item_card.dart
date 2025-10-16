import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lyqx_store/components/texts/body_text.dart';
import 'package:lyqx_store/data/enums/font_family_type.dart';
import 'package:lyqx_store/data/models/product.dart';
import 'package:lyqx_store/screens/product_screen.dart';

class StoreItemCard extends StatelessWidget {
  final Product product;
  final bool isFavorite;
  final VoidCallback onTapFavorite;
  final Color? backgroundColor;

  const StoreItemCard({
    super.key,
    required this.product,
    required this.onTapFavorite,
    this.isFavorite = false,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push(ProductScreen.routeName, extra: product);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: (backgroundColor ?? const Color(0xFF1F2223)).withValues(
            alpha: 0.05,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 21),
              child: Image.network(
                product.image, // Use network image from Product
                height: 70,
                width: 70,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 166,
                            child: BodyText(
                              text: product.title,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              fontFamilyType: FontFamilyType.urbanist,
                            ),
                          ),
                          const SizedBox(height: 4),
                          BodyText(
                            text: product.category,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            fontFamilyType: FontFamilyType.urbanist,
                            fontColor: Colors.black.withValues(alpha: .5),
                          ),
                        ],
                      ),
                      const SizedBox(width: 16),
                      GestureDetector(
                        onTap: () {
                          onTapFavorite();
                        },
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
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, size: 10),
                      const SizedBox(width: 4),
                      BodyText(
                        text: product.rating.rate.toStringAsFixed(2),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        fontFamilyType: FontFamilyType.urbanist,
                        fontColor: Colors.black,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  BodyText(
                    text: "\$${product.price.toStringAsFixed(2)}",
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    fontFamilyType: FontFamilyType.urbanist,
                    fontColor: Colors.black.withValues(alpha: .5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
