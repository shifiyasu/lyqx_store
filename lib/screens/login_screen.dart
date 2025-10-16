import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lyqx_store/components/custom_button.dart';
import 'package:lyqx_store/components/texts/title_text.dart';
import 'package:lyqx_store/enums/font_family_type.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          child: Container(
            padding: EdgeInsets.all(12),
            // margin: EdgeInsets.symmetric(horizontal: 17),
            decoration: BoxDecoration(
              border: Border.all(color: Color(0xFFE8ECF4)),
              borderRadius: BorderRadius.circular(10),
            ),
            child: SvgPicture.asset(
              'assets/icons/back_arrow.svg',
              height: 19,
              width: 19,
            ),
          ),
          onTap: () {
            // Add your back button's onPressed logic here
          },
        ),
      ),
      body: Column(
        children: [
          SvgPicture.asset('assets/icons/logo.svg', width: 58, height: 58),
          SizedBox(height: 17),
          TitleText(
            text: 'Fake Store',
            fontFamilyType: FontFamilyType.urbanist,
            fontSize: 28,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: 40),
          CustomButton(label: 'Login', onPressed: () {}),
        ],
      ),
    );
  }
}
