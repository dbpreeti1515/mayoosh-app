import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class PetController extends GetxController {
  // Texts stored as a map


  TextEditingController specialInstructionController = TextEditingController();
  TextEditingController petNameController = TextEditingController();

  // State variables
  var selectedDuration = "Select duration".obs;
  var selectedService = "Walking".obs;
  var specialInstruction = "".obs;
  var petName = "".obs;
}

