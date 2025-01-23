import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

Widget MyTextField({
  required TextEditingController controller,
  required String label,
  required String icon,
  TextInputType keyboardType = TextInputType.text,
  required double width,
  String? errorText,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        width: double.infinity,
        height: 62,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(width * 0.02),
        ),
        child: TextField(
          controller: controller,
          style: const TextStyle(color: Colors.black),
          keyboardType: keyboardType,
          decoration: InputDecoration(
            labelText: label,
            labelStyle: const TextStyle(color: Colors.black),
            contentPadding: const EdgeInsets.only(left: 45, right: 10, top: 10),
            border: InputBorder.none,
            prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
            prefixIcon: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              child: SvgPicture.asset(
                icon,
                width: 40,
                height: 46,
              ),
            ),
          ),
        ),
      ),
      if (errorText != null && errorText.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            errorText,
            style: TextStyle(color: Colors.red, fontSize: width * 0.03),
          ),
        ),
    ],
  );
}