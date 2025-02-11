import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final String? heading;
  final String hint;
  final int? maxLines;
  final ValueChanged<String>? onChanged;
  final TextEditingController controller;
  final String? errorMessage;


  const MyTextField({
    Key? key,
    this.heading,
    required this.hint,
    this.maxLines,
    this.onChanged,
    required this.controller,
    this.errorMessage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (heading != null)
          Padding(
            padding: EdgeInsets.only(bottom: height * 0.01),
            child: Text(
              heading!,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16, // You can replace this with AppSizer.fontSize16
              ),
            ),
          ),
        TextField(
          controller: controller,
          maxLines: maxLines ?? 1,
          decoration: InputDecoration(
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(width * 0.03),
              borderSide: const BorderSide(color: Colors.grey), // Replace with AppColor.custom_border_color
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(width * 0.03),
              borderSide: const BorderSide(color: Colors.grey), // Replace with AppColor.custom_border_color
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(width * 0.03),
              borderSide: const BorderSide(color: Colors.grey), // Replace with AppColor.custom_border_color
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: width * 0.042, vertical: height * 0.02),
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey),
            errorText: errorMessage,
          ),
          onChanged: onChanged ?? (value){},
        ),
        SizedBox(height: height*0.02,)
      ],
    );
  }
}
