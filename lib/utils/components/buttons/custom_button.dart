import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class CustomButton extends StatelessWidget {
   CustomButton( {required this.text, required this.onTap, required this.isButtonEnabled});
   final String text;
    RxBool isButtonEnabled ;
    VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Obx(
          () => GestureDetector(
        onTap: isButtonEnabled.value ?? false
            ? onTap
            : null,
        child: Container(
          width: width * 0.9,
          height: height * 0.07,
          decoration: BoxDecoration(
            gradient: isButtonEnabled.value ?? false
                ? const LinearGradient(
              colors: [Color(0xFFFF7043), Color(0xFFFFA726)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            )
                : null,
            color: isButtonEnabled.value ?? false
                ? null
                : Colors.grey.shade400,
            borderRadius: BorderRadius.circular(width * 0.02),
          ),
          child: Center(
            child: Text(
               text,
              style: TextStyle(
                fontSize: width * 0.045,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}