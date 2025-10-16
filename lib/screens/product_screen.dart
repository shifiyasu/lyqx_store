import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lyqx_store/components/custom_button.dart';
import 'package:lyqx_store/components/texts/body_text.dart';
import 'package:lyqx_store/components/texts/title_text.dart';
import 'package:lyqx_store/enums/font_family_type.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F7FA),
      appBar: AppBar(
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
          Spacer(),
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset(
              'assets/icons/heart_outline.svg',
              height: 16,
              width: 16,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Spacer(),
          Center(child: Image.asset('assets/images/xbox.png')),
          Spacer(),
          _buildItemDescription(
            title: 'Xbox One Elite Series 2 \nController',
            subtitle: 'Gaming Category',
            rating: 4.5,
            reviewCount: 12,
          ),
          _buildCartOption(),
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
            fontColor: Colors.black.withValues(alpha: 0.75),
          ),
          const SizedBox(height: 8),
          BodyText(
            text: subtitle,
            fontWeight: FontWeight.w600,
            fontColor: Colors.black.withValues(alpha: 0.5),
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
                fontColor: Color(0xFFA6A6AA),
                fontFamilyType: FontFamilyType.urbanist,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCartOption() {
    return Container(
      color: Color(0xFFFFE8B2),
      padding: EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 48),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BodyText(
                text: 'Price',
                fontSize: 12,
                fontFamilyType: FontFamilyType.inter,
                height: 1,
                fontWeight: FontWeight.w500,
                fontColor: Color(0xFF616161),
              ),
              TitleText(
                text: '\$79.99',
                fontFamilyType: FontFamilyType.lora,
                fontSize: 20,
                fontColor: Color(0xFF3A3A3A),
              ),
              SizedBox(height: 8),
            ],
          ),
          SizedBox(width: 24),
          Flexible(
            child: CustomButton(label: 'Add to Cart', onPressed: () {}),
          ),
        ],
      ),
    );
  }
}
