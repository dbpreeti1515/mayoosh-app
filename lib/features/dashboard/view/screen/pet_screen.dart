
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
import '../../controller/pet_controller.dart';

class PetScreen extends StatelessWidget {
  final PetController controller = Get.put(PetController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: const CustomAppBar(
        title: "Pet Service",
        showBackButton: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.02),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
               
              MyTextField(hint: "Dog, Cat, Rabbit, Bird, Fish, Turttle", controller: controller.petNameController, onChanged: (value){controller.petName.value = value;},),

              CustomDropdown(heading: "Type of pet service needed : ", selectedValue: controller.selectedService, items: [
                "Walking",
                "Grooming",
                "Bathing",
                "Pet Sitting"
              ]),

              
              CustomTimeSelector(
                heading: "At what time you need the service ?",
                selectedTime: controller.selectedDuration, // ✅ Pass RxString directly
              ),

              SizedBox(height: height * 0.02),
              // Bathroom Cleaning Checkbox (Tightly Spaced)

              MyTextField(
                heading: "Any Special Instruction",
                hint: "Enter instructions : (eg - Allergies, Diet - favourite activities, feeding schedule etc)",
                controller: controller.specialInstructionController,
                errorMessage: null, // or provide an error message
                onChanged : (value) => controller.specialInstruction.value = value,
                maxLines: 4,//
              ),


              SizedBox(height: height * 0.03),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24.0),
        child: CustomPrimaryButton(text: "Find a Service Partner", onTap: (){}, isButtonEnabled: true.obs),
      ),
    );
  }
}


