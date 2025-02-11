import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ElderlyCareController extends GetxController {

  TextEditingController specialInstructionController = TextEditingController();
  TextEditingController medicalContionsController = TextEditingController();

  // State variables
  var selectedTypeOfCare = "Full-Time Care".obs;
  var selectedFrequency = "Daily".obs;
  var selectedDurationOfService = "1-2 hours".obs;//
  var selectedMobility = "Select duration".obs;
  var selectedCare = "Medical Assistance".obs;
  var selectedMedicalContions = "".obs;
  var specialInstruction = "".obs;
}

