import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
// import 'package:google_fonts/google_fonts.dart';

class MyHeadingTextInter extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
  TextStyle? headingStyle;

  MyHeadingTextInter({
    super.key,
    required this.text,
    this.fontSize,
    this.color,
    this.fontWeight,
    this.height,
    this.maxLines,
    this.textAlign,
    this.textDecoration,
    this.headingStyle,

  });

  @override
  Widget build(BuildContext context) {
    final heights = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Text(
      text,
      style: GoogleFonts.inter(
          fontSize: fontSize ?? width*0.07,
          fontWeight: fontWeight ?? FontWeight.normal,
          fontStyle: FontStyle.normal,
          color: color ?? Colors.black,
          height: height ?? (heights > 650 ? heights / 600 : heights / 600),
          decoration: textDecoration ?? TextDecoration.none),
      textAlign: textAlign??TextAlign.center,
      maxLines: maxLines ?? 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}