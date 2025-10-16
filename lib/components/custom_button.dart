import 'package:flutter/material.dart';
import 'package:lyqx_store/components/texts/body_text.dart';
import 'package:lyqx_store/data/enums/font_family_type.dart';

class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color textColor;
  final double borderRadius;
  final double height;
  final TextStyle? textStyle;

  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.backgroundColor = Colors.black,
    this.textColor = Colors.white,
    this.borderRadius = 6.0,
    this.height = 48.0, // default height
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, // takes all horizontal space
      height: height, // customizable height
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          elevation: 0,
        ),
        child: BodyText(
          text: label,
          fontColor: textColor,
          fontWeight: FontWeight.w600,
          fontSize: 16,
          fontFamilyType: FontFamilyType.urbanist,
        ),
      ),
    );
  }
}
