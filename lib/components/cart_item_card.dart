import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lyqx_store/components/texts/body_text.dart';
import 'package:lyqx_store/data/enums/font_family_type.dart';
import 'package:lyqx_store/data/models/cart_item.dart';

class CartItemCard extends StatelessWidget {
  final CartItem cartItem;
  final VoidCallback? onIncrement;
  final VoidCallback? onDecrement;
  final VoidCallback? onDismissed;

  const CartItemCard({
    super.key,
    required this.cartItem,
    this.onIncrement,
    this.onDecrement,
    this.onDismissed,
  });

  @override
  Widget build(BuildContext context) {
    final product = cartItem.product;

    return Dismissible(
      key: Key(product.id.toString()), // use product id as unique key
      direction: DismissDirection.endToStart,
      onDismissed: (_) {
        if (onDismissed != null) onDismissed!();
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        color: const Color(0xFFCC474E),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 24),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.network(
              product.image,
              height: 70,
              width: 70,
              fit: BoxFit.cover,
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 180,
                  child: BodyText(
                    text: product.title,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    fontFamilyType: FontFamilyType.urbanist,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: const Color(0xFFD9D9D9)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        onTap: onDecrement,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: SvgPicture.asset(
                            'assets/icons/minus_circle.svg',
                          ),
                        ),
                      ),
                      Container(
                        width: 1,
                        color: const Color(0xFFD9D9D9),
                        height: 36,
                      ),
                      const SizedBox(width: 12),
                      BodyText(text: '${cartItem.quantity}'),
                      const SizedBox(width: 12),
                      Container(
                        width: 1,
                        color: const Color(0xFFD9D9D9),
                        height: 36,
                      ),
                      GestureDetector(
                        onTap: onIncrement,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: SvgPicture.asset(
                            'assets/icons/plus_circle.svg',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Spacer(),
            BodyText(
              text:
                  '\$${(product.price * cartItem.quantity).toStringAsFixed(2)}',
              fontFamilyType: FontFamilyType.urbanist,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}
