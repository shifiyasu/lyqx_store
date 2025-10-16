import 'package:flutter/material.dart';
import 'package:lyqx_store/components/cart_item.dart';
import 'package:lyqx_store/components/custom_appbar.dart';
import 'package:lyqx_store/components/custom_button.dart';
import 'package:lyqx_store/components/texts/body_text.dart';
import 'package:lyqx_store/components/texts/title_text.dart';
import 'package:lyqx_store/enums/font_family_type.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Cart'),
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
                    CartItem(
                      id: 'item1',
                      imagePath: 'assets/images/item_1.png',
                      title: '"Awaken, My Love!"',
                      price: 19.99,
                      quantity: 1,
                      onIncrement: () {},
                      onDecrement: () {},
                      onDismissed: () {},
                    ),
                    CartItem(
                      id: 'item2',
                      imagePath: 'assets/images/item_2.png',
                      title: 'Drake Lane Demo Tapes',
                      price: 19.99,
                      quantity: 1,
                      onIncrement: () {},
                      onDecrement: () {},
                      onDismissed: () {},
                    ),
                    CartItem(
                      id: 'item1',
                      imagePath: 'assets/images/item_3.png',
                      title: '4 Your Eyez Only',
                      price: 19.99,
                      quantity: 1,
                      onIncrement: () {},
                      onDecrement: () {},
                      onDismissed: () {},
                    ),
                  ],
                ),
              ),
            ),
            _buildCartOption(),
          ],
        ),
      ),
    );
  }

  Widget _buildCartOption() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE8ECF4), width: 1)),
      ),

      padding: EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 48),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BodyText(
                text: 'Cart Total',
                fontSize: 12,
                fontFamilyType: FontFamilyType.inter,
                height: 1,
                fontWeight: FontWeight.w500,
                fontColor: Color(0xFF616161),
              ),
              TitleText(
                text: '\$165.97',
                fontFamilyType: FontFamilyType.lora,
                fontSize: 20,
                fontColor: Color(0xFF3A3A3A),
              ),
              SizedBox(height: 8),
            ],
          ),
          SizedBox(width: 24),
          Flexible(
            child: CustomButton(label: 'Checkout', onPressed: () {}),
          ),
        ],
      ),
    );
  }
}
