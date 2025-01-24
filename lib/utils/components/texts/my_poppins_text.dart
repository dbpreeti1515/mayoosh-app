import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../constants/app_color.dart';
import '../../../constants/app_sizer.dart';

// import 'package:google_fonts/google_fonts.dart';

class MyHeadingTextPoppins extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
  TextStyle? headingStyle;

  MyHeadingTextPoppins({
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
      style: GoogleFonts.poppins(
          fontSize: fontSize ?? AppSizer.fontSize24,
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

class MySubHeadingTextPoppins extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
  TextStyle? headingStyle;

  MySubHeadingTextPoppins({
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
      style: GoogleFonts.poppins(
          fontSize: fontSize ?? AppSizer.fontSize16,
          fontWeight: fontWeight ?? FontWeight.normal,
          fontStyle: FontStyle.normal,
          color: color ?? AppColor.light_grey,
          height: height ?? (heights > 650 ? heights / 600 : heights / 600),
          decoration: textDecoration ?? TextDecoration.none),
      textAlign: textAlign??TextAlign.center,
      maxLines: maxLines ?? 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class MyPoppinText12 extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
  TextStyle? headingStyle;

  MyPoppinText12({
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
      style: GoogleFonts.poppins(
          fontSize: fontSize ?? AppSizer.fontSize12,
          fontWeight: fontWeight ?? FontWeight.normal,
          fontStyle: FontStyle.normal,
          color: color ?? AppColor.black,
          height: height ?? (heights > 650 ? heights / 600 : heights / 600),
          decoration: textDecoration ?? TextDecoration.none),
      textAlign: textAlign??TextAlign.center,
      maxLines: maxLines ?? 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class MyPoppinText14 extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
  TextStyle? headingStyle;

  MyPoppinText14({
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
      style: GoogleFonts.poppins(
          fontSize: fontSize ?? AppSizer.fontSize14,
          fontWeight: fontWeight ?? FontWeight.normal,
          fontStyle: FontStyle.normal,
          color: color ?? AppColor.black,
          height: height ?? (heights > 650 ? heights / 600 : heights / 600),
          decoration: textDecoration ?? TextDecoration.none),
      textAlign: textAlign??TextAlign.center,
      maxLines: maxLines ?? 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class MyPoppinText18 extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
  TextStyle? headingStyle;

  MyPoppinText18({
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
      style: GoogleFonts.poppins(
          fontSize: fontSize ?? AppSizer.fontSize18,
          fontWeight: fontWeight ?? FontWeight.normal,
          fontStyle: FontStyle.normal,
          color: color ?? AppColor.black,
          height: height ?? (heights > 650 ? heights / 600 : heights / 600),
          decoration: textDecoration ?? TextDecoration.none),
      textAlign: textAlign??TextAlign.center,
      maxLines: maxLines ?? 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class MyPoppinText18Bold extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
  TextStyle? headingStyle;

  MyPoppinText18Bold({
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
      style: GoogleFonts.poppins(
          fontSize: fontSize ?? AppSizer.fontSize18,
          fontWeight: fontWeight ?? FontWeight.w500,
          fontStyle: FontStyle.normal,
          color: color ?? AppColor.black,
          height: height ?? (heights > 650 ? heights / 600 : heights / 600),
          decoration: textDecoration ?? TextDecoration.none),
      textAlign: textAlign??TextAlign.center,
      maxLines: maxLines ?? 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class MyPoppinText16 extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
  TextStyle? headingStyle;

  MyPoppinText16({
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
      style: GoogleFonts.poppins(
          fontSize: fontSize ?? AppSizer.fontSize16,
          fontWeight: fontWeight ?? FontWeight.normal,
          fontStyle: FontStyle.normal,
          color: color ?? AppColor.black,
          height: height ?? (heights > 650 ? heights / 600 : heights / 600),
          decoration: textDecoration ?? TextDecoration.none),
      textAlign: textAlign??TextAlign.center,
      maxLines: maxLines ?? 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class MyPoppinText20 extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
  TextStyle? headingStyle;

  MyPoppinText20({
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
      style: GoogleFonts.poppins(
          fontSize: fontSize ?? AppSizer.fontSize20,
          fontWeight: fontWeight ?? FontWeight.w600,
          fontStyle: FontStyle.normal,
          color: color ?? AppColor.black,
          height: height ?? (heights > 650 ? heights / 600 : heights / 600),
          decoration: textDecoration ?? TextDecoration.none),
      textAlign: textAlign??TextAlign.center,
      maxLines: maxLines ?? 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class MyPoppinText22 extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
  TextStyle? headingStyle;

  MyPoppinText22({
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
      style: GoogleFonts.poppins(
          fontSize: fontSize ?? AppSizer.fontSize22,
          fontWeight: fontWeight ?? FontWeight.w600,
          fontStyle: FontStyle.normal,
          color: color ?? AppColor.black,
          height: height ?? (heights > 650 ? heights / 600 : heights / 600),
          decoration: textDecoration ?? TextDecoration.none),
      textAlign: textAlign??TextAlign.center,
      maxLines: maxLines ?? 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}