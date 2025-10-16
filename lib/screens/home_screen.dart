import 'package:flutter/material.dart';
import 'package:lyqx_store/components/custom_appbar.dart';
import 'package:lyqx_store/components/store_item_card.dart';
import 'package:lyqx_store/components/texts/title_text.dart';
import 'package:lyqx_store/enums/font_family_type.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Welcome, \nUsername'),
      body: Container(
        height: MediaQuery.sizeOf(context).height,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 32),
            Flexible(
              child: ListView(
                children: [
                  TitleText(
                    text: 'Fake Store',
                    fontFamilyType: FontFamilyType.urbanist,
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 22),
                  StoreItemCard(
                    assetName: 'item_1',
                    title: '"Awaken, My Love!"',
                    subtitle: 'Childish Gambino',
                    rating: 4.25,
                    price: 19.99,
                  ),
                  StoreItemCard(
                    assetName: 'item_2',
                    title: 'Dark Lane Tapes',
                    subtitle: 'Drake',
                    rating: 4.25,
                    price: 32.99,
                  ),
                  StoreItemCard(
                    assetName: 'item_3',
                    title: '4 Your Eyez Only',
                    subtitle: 'JCole',
                    rating: 4.25,
                    price: 28.99,
                  ),
                  StoreItemCard(
                    assetName: 'item_3',
                    title: '4 Your Eyez Only',
                    subtitle: 'JCole',
                    rating: 4.25,
                    price: 28.99,
                  ),
                  StoreItemCard(
                    assetName: 'item_3',
                    title: '4 Your Eyez Only',
                    subtitle: 'JCole',
                    rating: 4.25,
                    price: 28.99,
                  ),
                  StoreItemCard(
                    assetName: 'item_3',
                    title: '4 Your Eyez Only',
                    subtitle: 'JCole',
                    rating: 4.25,
                    price: 28.99,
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
