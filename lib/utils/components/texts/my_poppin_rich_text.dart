import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:morp_app/constants/app_color.dart';
import 'package:morp_app/constants/app_sizer.dart';

class MyPoppinRichText extends StatelessWidget {
  final String firstText;
  final String highlightedText;
  final double? fontSize;
  final Color? firstTextColor;
  final Color? highlightedTextColor;
  final FontWeight? fontWeight;
  final FontWeight? fontWeight1;
  final FontWeight? fontWeight2;
  final double? height;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;

  const MyPoppinRichText({
    Key? key,
    required this.firstText,
    required this.highlightedText,
    this.fontSize,
    this.firstTextColor,
    this.highlightedTextColor,
    this.fontWeight,
    this.fontWeight1,
    this.fontWeight2,
    this.height,
    this.textAlign,
    this.textDecoration,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final heights = MediaQuery.sizeOf(context).height;

    return RichText(
      textAlign: textAlign ?? TextAlign.center,
      text: TextSpan(
        children: [
          TextSpan(
            text: firstText,
            style: GoogleFonts.poppins(
              fontSize: fontSize ?? AppSizer.fontSize20,
              fontWeight: fontWeight ?? fontWeight1 ?? FontWeight.w600,
              color: firstTextColor ?? Colors.black,
              height: height ?? (heights > 650 ? heights / 600 : heights / 600),
              decoration: textDecoration ?? TextDecoration.none,
            ),
          ),
          TextSpan(
            text: highlightedText,
            style: GoogleFonts.poppins(
              fontSize: fontSize ?? AppSizer.fontSize20,
              fontWeight: fontWeight ?? fontWeight2 ?? FontWeight.w600,
              color: highlightedTextColor ?? AppColor.primaryColor,
              height: height ?? (heights > 650 ? heights / 600 : heights / 600),
              decoration: textDecoration ?? TextDecoration.none,
            ),
          ),
        ],
      ),
    );
  }

}
