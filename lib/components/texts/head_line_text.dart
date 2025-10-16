import 'package:flutter/material.dart';
import 'package:lyqx_store/data/enums/font_family_type.dart';

class HeadLineText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? fontColor;
  final FontFamilyType fontFamilyType;
  final FontWeight? fontWeight;
  final int? maxLines;
  final TextDecoration? textDecoration;
  final TextOverflow? overflow;
  final TextAlign? textAlign;
  final double? height;

  const HeadLineText({
    super.key,
    required this.text,
    this.fontSize,
    this.fontColor,
    this.fontFamilyType = FontFamilyType.inter,
    this.fontWeight,
    this.maxLines,
    this.textDecoration,
    this.overflow,
    this.textAlign,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme.bodyLarge;

    return Text(
      text,
      style: theme?.copyWith(
        color: fontColor ?? Colors.black,
        fontSize: fontSize ?? 36,
        fontWeight: fontWeight ?? FontWeight.bold,
        fontFamily: fontFamilyType.fontName,
        height: height ?? 1.25,
        decoration: textDecoration ?? TextDecoration.none,
      ),
      maxLines: maxLines ?? 1,
      overflow: overflow ?? TextOverflow.ellipsis,
      textAlign: textAlign ?? TextAlign.start,
    );
  }
}
