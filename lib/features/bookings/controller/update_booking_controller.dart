import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class UpdateBookingController extends GetxController {


  TextEditingController specialInstructionController = TextEditingController();

  // State variables
  var selectedMealType = "Vegetarian".obs;
  var selectedNoOfPeople = "1-2 people".obs;
  var selectedNoOfMeals = "1 meal".obs;
  var selectedDuration = "Select duration".obs;
  var specialInstruction = "".obs;
}

