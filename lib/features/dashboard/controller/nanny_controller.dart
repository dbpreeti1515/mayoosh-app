import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class NannyController extends GetxController {

  TextEditingController specialInstructionController = TextEditingController();
  TextEditingController medicalContionsController = TextEditingController();

  // State variables
  var selectedAgeOfChild = "Infant (0-1)".obs;
  var selectedKindOfService = "Full-time Care".obs;
  var selectedDurationOfService = "Half an hour".obs;
  var selectedFrequency = "Daily".obs;
  var specialInstruction = "".obs;

  final selectedResponsibilities = <String>[].obs;
}

