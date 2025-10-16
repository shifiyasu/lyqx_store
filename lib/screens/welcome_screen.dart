import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lyqx_store/components/custom_button.dart';
import 'package:lyqx_store/components/texts/title_text.dart';
import 'package:lyqx_store/data/enums/font_family_type.dart';
import 'package:lyqx_store/screens/login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  static const routeName = '/welcome-screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.maxFinite,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/login_background.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            Spacer(flex: 2),
            SvgPicture.asset('assets/icons/logo.svg', width: 58, height: 58),
            SizedBox(height: 17),
            TitleText(
              text: 'Fake Store',
              fontFamilyType: FontFamilyType.urbanist,
              fontSize: 28,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: 40),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: CustomButton(
                label: 'Login',
                onPressed: () {
                  context.go(LoginScreen.routeName);
                },
              ),
            ),

            Spacer(),
          ],
        ),
      ),
    );
  }
}
