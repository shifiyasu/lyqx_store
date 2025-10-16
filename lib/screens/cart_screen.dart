import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lyqx_store/components/cart_item_card.dart';
import 'package:lyqx_store/components/custom_appbar.dart';
import 'package:lyqx_store/components/custom_button.dart';
import 'package:lyqx_store/components/texts/body_text.dart';
import 'package:lyqx_store/components/texts/title_text.dart';
import 'package:lyqx_store/data/enums/font_family_type.dart';
import 'package:lyqx_store/logic/cart/cart_cubit.dart';
import 'package:lyqx_store/services/di/injection.dart';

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
                child: BlocBuilder<CartCubit, CartState>(
                  builder: (context, state) {
                    final cartCubit = getIt<CartCubit>();
                    final cartItems = state is CartUpdated
                        ? state.items
                        : cartCubit.items;

                    if (cartItems.isEmpty) {
                      return const Center(
                        child: BodyText(text: 'Your cart is empty'),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.only(bottom: 16),
                      itemCount: cartItems.length,
                      itemBuilder: (context, index) {
                        final item = cartItems[index];
                        return CartItemCard(
                          cartItem: item,
                          onIncrement: () {
                            cartCubit.incrementProduct(item.product);
                          },
                          onDecrement: () {
                            cartCubit.decrementProduct(item.product);
                          },
                          onDismissed: () {
                            cartCubit.removeProduct(item.product);
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ),
            BlocBuilder<CartCubit, CartState>(
              builder: (context, state) {
                final cartCubit = getIt<CartCubit>();
                final total = cartCubit.totalPrice;

                return _buildCartOption(total);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCartOption(double total) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE8ECF4), width: 1)),
      ),
      padding: const EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 48),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BodyText(
                text: 'Cart Total',
                fontSize: 12,
                fontFamilyType: FontFamilyType.inter,
                height: 1,
                fontWeight: FontWeight.w500,
                fontColor: Color(0xFF616161),
              ),
              TitleText(
                text: '\$${total.toStringAsFixed(2)}',
                fontFamilyType: FontFamilyType.lora,
                fontSize: 20,
                fontColor: const Color(0xFF3A3A3A),
              ),
              const SizedBox(height: 8),
            ],
          ),
          const SizedBox(width: 24),
          Flexible(
            child: CustomButton(label: 'Checkout', onPressed: () {}),
          ),
        ],
      ),
    );
  }
}
