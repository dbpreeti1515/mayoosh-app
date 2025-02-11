import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:morp_app/constants/app_color.dart';
import 'package:morp_app/utils/components/texts/my_poppins_text.dart';

import '../../../constants/app_color.dart';
import '../../../constants/app_sizer.dart';

class CustomPrimaryButton extends StatelessWidget {
   CustomPrimaryButton( {required this.text,  required this.onTap,this.horizontal, this.vertical, required this.isButtonEnabled});
   final String text;
    RxBool isButtonEnabled;
   double? horizontal;
   double? vertical;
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
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: horizontal??1, vertical: vertical??1),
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
              child: MyPoppinText(
                 text : text,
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

class CustomSecondaryButton extends StatelessWidget {
   CustomSecondaryButton( {required this.text,this.horizontal, this.vertical, required this.onTap});
  final String text;
  VoidCallback onTap;
  double? horizontal;
  double? vertical;
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return GestureDetector(
      onTap:  onTap ,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal:horizontal ?? 1 , vertical:vertical ?? 1 ),
        child: Container(
          width: width * 0.9,
          height: height * 0.07,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(width * 0.02),
              border:  Border.all(
                color: AppColor.primaryColor,)
          ),
          child: Center(
            child:  MyPoppinText(
              text : text,
              fontSize: width * 0.045,
              fontWeight: FontWeight.w700,
              color: AppColor.primaryColor,

            ),
          ),
        ),
      ),
    );
  }
}

class CustomButton3 extends StatelessWidget {
  CustomButton3( {required this.text, required this.onTap});
  final String text;
  VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return GestureDetector(
      onTap:  onTap ,
      child: Container(
        width: width * 0.35,
        height: height * 0.04,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(width * 0.02),
            border:  Border.all(
              color: Colors.black26,)
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: AppSizer.fontSize14,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}

