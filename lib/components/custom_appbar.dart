import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lyqx_store/components/texts/title_text.dart';
import 'package:lyqx_store/enums/font_family_type.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final FontFamilyType fontFamilyType;
  final double fontSize;
  final FontWeight fontWeight;
  final Widget? leading;
  final List<Widget>? actions;
  final Color backgroundColor;

  const CustomAppBar({
    super.key,
    required this.title,
    this.fontFamilyType = FontFamilyType.urbanist,
    this.fontSize = 24,
    this.fontWeight = FontWeight.w500,
    this.leading,
    this.actions,
    this.backgroundColor = Colors.white,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      centerTitle: false,
      title: Padding(
        padding: const EdgeInsets.only(left: 10.0),
        child: TitleText(
          text: title,
          fontFamilyType: FontFamilyType.urbanist,
          fontSize: 24,
          fontWeight: FontWeight.w600,
          maxLines: 2,
        ),
      ),
      actions:
          actions ??
          [
            GestureDetector(
              onTap: () {},
              child: Padding(
                padding: const EdgeInsets.only(right: 24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset('assets/icons/log_out.svg'),
                    Text('Log out'),
                  ],
                ),
              ),
            ),
          ],
    );
  }
}
