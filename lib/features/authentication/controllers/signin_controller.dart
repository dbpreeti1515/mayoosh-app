import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../constants/route_constant.dart';

class SignInController extends GetxController {
  // Controllers for TextFields
  final contactController = TextEditingController();

  // Reactive variables for validation
  RxString contactError = ''.obs;
  RxBool isButtonEnabled = false.obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    // Add listeners to validate inputs in real-time
    contactController.addListener(() {
      validateContact(contactController.text);
      updateButtonState();
    });
  }

  // Validate Contact Number (must be 10 digits)
  void validateContact(String contact) {
    if (contact.trim().isEmpty) {
      contactError.value = 'Contact Number is required';
    } else if (contact.length != 10 || !RegExp(r'^[0-9]+$').hasMatch(contact)) {
      contactError.value = 'Contact Number must be 10 digits';
    } else {
      contactError.value = '';
    }
  }

  // Check if the button should be enabled
  void updateButtonState() {
    if (contactError.value.isEmpty && contactController.text.isNotEmpty) {
      isButtonEnabled.value = true;
    } else {
      isButtonEnabled.value = false;
    }
  }

  // Method to handle Sign-In
  void signIn(BuildContext context) {
    if (!isButtonEnabled.value) return;

    // Perform Sign-In logic here
    isLoading.value = true;

    Future.delayed(Duration(seconds: 3), (){
      isLoading.value = false;
      context.push(AppRoutes.otp_screen);
    });
    // Get.toNamed('/dashboard'); // Example navigation
  }

  @override
  void onClose() {
    contactController.dispose();
    super.onClose();
  }
}
