
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:morp_app/features/dashboard/controller/cook_controller.dart';
import 'package:morp_app/utils/components/buttons/custom_button.dart';
import 'package:morp_app/utils/components/custom_drop_down.dart';
import '../../../../constants/app_color.dart';
import '../../../../constants/app_sizer.dart';
import '../../../../utils/components/custom_radio_button.dart';
import '../../../../utils/components/texts/my_poppins_text.dart';
import '../../../../utils/custom_app_bar.dart';
import '../../../../utils/custom_time_selector.dart';
import '../../../../utils/text_field/my_text_field.dart';
import '../../controller/maid_controller.dart';

class CookScreen extends StatelessWidget {
  final CookController controller = Get.put(CookController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: const CustomAppBar(
        title: "Cook",
        showBackButton: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.02),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [


              CustomRadioButton(
                list: ["Vegetarian", "Non-Vegetarian",],
                heading: 'What type of meals do you need?',
                selectedFrequency: controller.selectedMealType, // ✅ Pass RxString directly
              ),

              CustomDropdown(heading: "How many people need to be served?", selectedValue: controller.selectedNoOfPeople, items: [
                "1-2 people",
                "3-4 people",
                "5-6 people",
                "7+ people"
              ]),

              CustomRadioButton(
                list: ["1 meal", "2 meals","3 meals","More than 3 meals",],
                heading: 'How many meals a day do you require?',
                selectedFrequency: controller.selectedNoOfPeople, // ✅ Pass RxString directly
              ),


              CustomTimeSelector(
                heading: "At what time you need the service ?",
                selectedTime: controller.selectedDuration, // ✅ Pass RxString directly
              ),

              SizedBox(height: height * 0.02),
              // Bathroom Cleaning Checkbox (Tightly Spaced)

              MyTextField(
                heading: "Any Special Instruction",
                hint: "Enter instructions : (eg - Allergies, Diet - specific meal preparation)",
                controller: controller.specialInstructionController,
                errorMessage: null, // or provide an error message
                onChanged : (value) => controller.specialInstruction.value = value,
                maxLines: 4,//
              ),

            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24.0),
        child: CustomPrimaryButton(text: controller.texts["find_partner"]!, onTap: (){}, isButtonEnabled: true.obs),
      ),
    );
  }
}


