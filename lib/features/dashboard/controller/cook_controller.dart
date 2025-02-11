import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class CookController extends GetxController {
  // Texts stored as a map
  final Map<String, String> texts = {
    "title": "Maid",
    "cleaning_frequency": "How often do you need cleaning?",
    "daily": "Daily",
    "weekly": "Weekly",
    "biweekly": "Bi-weekly",
    "monthly": "Monthly",
    "custom": "Custom",
    "rooms_question": "How many rooms are in your home?",
    "time_question": "At what time you need the service?",
    "duration_question": "Approximate cleaning time needed",
    "include_bathroom": "Include bathroom cleaning",
    "bathrooms": "Number of bathrooms",
    "special_instruction": "Any special instruction",
    "find_partner": "Find a Service Partner",
  };

  TextEditingController specialInstructionController = TextEditingController();

  // State variables
  var selectedMealType = "Vegetarian".obs;
  var selectedNoOfPeople = "1-2 people".obs;
  var selectedNoOfMeals = "1 meal".obs;
  var selectedDuration = "Select duration".obs;
  var specialInstruction = "".obs;
}

