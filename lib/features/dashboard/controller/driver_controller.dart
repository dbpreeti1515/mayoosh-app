import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class DriverController extends GetxController {


  TextEditingController specialInstructionController = TextEditingController();

  // State variables

  var selectedDuration = "Select Time".obs;
  var selectedDate = "DD/MM/YYYY".obs;
  var specialInstruction = "".obs;
}

