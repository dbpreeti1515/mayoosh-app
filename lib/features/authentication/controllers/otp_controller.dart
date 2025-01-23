import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../constants/route_constant.dart';

class OtpController extends GetxController {
 static OtpController get instance => Get.find();

 RxBool isButtonEnabled = false.obs;
 RxBool isBlocking = false.obs;

 // OTP TextEditingControllers and FocusNodes
 final List<TextEditingController> otpControllers =
 List.generate(4, (_) => TextEditingController());
 final List<FocusNode> otpFocusNodes = List.generate(4, (_) => FocusNode());

 // Submit OTP
 void handleSubmit(BuildContext context) {
  final otp = otpControllers.map((controller) => controller.text).join();
  if (otp.length == 4) {
   isBlocking.value = true;

   // Simulate API call
   Future.delayed(Duration(seconds: 3), () {
    isBlocking.value = false;

    // Simulate successful verification
    // if (otp == "1234") {
    //  Get.snackbar(
    //   "Success",
    //   "OTP verified successfully!",
    //   snackPosition: SnackPosition.BOTTOM,
    //   backgroundColor: Colors.greenAccent,
    //   colorText: Colors.white,
    //  );
    //
    //  // Clear the fields after verification
    //  clearFields();
    // } else {
    //  Get.snackbar(
    //   "Error",
    //   "Invalid OTP. Please try again.",
    //   snackPosition: SnackPosition.BOTTOM,
    //   backgroundColor: Colors.redAccent,
    //   colorText: Colors.white,
    //  );
    // }

    context.push(AppRoutes.dashboard_screen);

   });
  } else {
   Get.snackbar(
    "Error",
    "Please enter a valid 4-digit OTP",
    snackPosition: SnackPosition.BOTTOM,
    backgroundColor: Colors.redAccent,
    colorText: Colors.white,
   );
  }
 }

 // Clear OTP fields
 void clearFields() {
  for (var controller in otpControllers) {
   controller.clear();
  }
  for (var focusNode in otpFocusNodes) {
   focusNode.unfocus();
  }
  isButtonEnabled.value = false;
  isBlocking.value = false;
 }


 // Initialize resources
 @override
 void onInit() {
  super.onInit();
  clearFields();
 }

 // Dispose resources
 @override
 void onClose() {
  for (var controller in otpControllers) {
   controller.dispose();
  }
  for (var focusNode in otpFocusNodes) {
   focusNode.dispose();
  }
  super.onClose();
 }
}
