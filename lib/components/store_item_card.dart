import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lyqx_store/components/texts/body_text.dart';
import 'package:lyqx_store/enums/font_family_type.dart';

class StoreItemCard extends StatelessWidget {
  final String assetName;
  final String title;
  final String subtitle;
  final double rating;
  final double price;
  final bool isFavorite;
  final VoidCallback? onTapFavorite;
  final Color? backgroundColor;

  const StoreItemCard({
    super.key,
    required this.assetName,
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.price,
    this.isFavorite = false,
    this.onTapFavorite,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: (backgroundColor ?? Color(0xFF1F2223)).withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 21),
            child: Image.asset(
              'assets/images/$assetName.png',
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
                            text: title,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            fontFamilyType: FontFamilyType.urbanist,
                          ),
                        ),
                        const SizedBox(height: 4),
                        BodyText(
                          text: subtitle,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          fontFamilyType: FontFamilyType.urbanist,
                          fontColor: Colors.black.withValues(alpha: .5),
                        ),
                      ],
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
                Row(
                  children: [
                    const Icon(Icons.star_rounded, size: 10),
                    const SizedBox(width: 4),
                    BodyText(
                      text: rating.toStringAsFixed(2),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      fontFamilyType: FontFamilyType.urbanist,
                      fontColor: Colors.black,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                BodyText(
                  text: "\$$price",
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
    );
  }
}
