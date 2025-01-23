import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../constants/route_constant.dart';

class SignUpController extends GetxController {
  // Controllers for TextFields
  final nameController = TextEditingController();
  final contactController = TextEditingController();

  // Reactive variables for validation
  var nameError = ''.obs;
  var contactError = ''.obs;
  var isButtonEnabled = false.obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    // Add listeners to validate inputs in real-time
    nameController.addListener(() {
      validateName(nameController.text);
      updateButtonState();
    });
    contactController.addListener(() {
      validateContact(contactController.text);
      updateButtonState();
    });
  }

  // Validate Full Name (should contain first and last name)
  void validateName(String name) {
    if (name.trim().isEmpty) {
      nameError.value = 'Full Name is required';
    } else if (!name.trim().contains(' ')) {
      nameError.value = 'Please enter both first and last names';
    } else {
      nameError.value = '';
    }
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
    if (nameError.value.isEmpty &&
        contactError.value.isEmpty &&
        nameController.text.isNotEmpty &&
        contactController.text.isNotEmpty) {
      isButtonEnabled.value = true;
    } else {
      isButtonEnabled.value = false;
    }
  }

  // Method to handle Sign-Up
  void signUp(BuildContext context) {
    if (!isButtonEnabled.value) return;

    // Perform Sign-Up logic here
    isLoading.value = true;

    Future.delayed(Duration(seconds: 3), (){
      isLoading.value = false;
      context.push(AppRoutes.otp_screen);
    });
    // Get.toNamed('/dashboard'); // Example navigation
  }

  @override
  void onClose() {
    nameController.dispose();
    contactController.dispose();
    super.onClose();
  }
}
