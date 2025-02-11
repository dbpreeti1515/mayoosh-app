import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:morp_app/features/dashboard/controller/cook_controller.dart';
import 'package:morp_app/features/dashboard/controller/elderly_care_controller.dart';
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

class ElderlyCareScreen extends StatelessWidget {
  final ElderlyCareController controller = Get.put(ElderlyCareController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: const CustomAppBar(
        title: "Elderly Care",
        showBackButton: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.05, vertical: height * 0.02),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomDropdown(
                  heading: "Duration of care required : ",
                  selectedValue: controller.selectedTypeOfCare,
                  items: [
                    "Full-Time Care",
                    "Part-Time Care",
                    "Emergency Care",
                    "Occasional Assistance"
                  ]),
              CustomRadioButton(
                list: ["Daily", "Weekly", "Bi-weekly", "Monthly", "Custom"],
                heading: 'Frequency of service needed :',
                selectedFrequency:
                    controller.selectedFrequency, // ✅ Pass RxString directly
              ),
              CustomDropdown(
                  heading: "Duration of service required : ",
                  selectedValue: controller.selectedDurationOfService,
                  items: [
                    "Half an hour",
                    "1-2 hours",
                    "3-4 hours",
                    "5-6 hours",
                    "7+ hours"
                  ]),
              CustomRadioButton(
                  heading: "Mobility level of the person :",
                  list: [
                    "Fully Independent",
                    "Requires Assistance",
                    "Bedridden",
                  ],
                  selectedFrequency: controller.selectedMobility),
              CustomDropdown(
                  heading: "Care Requirements : ",
                  selectedValue: controller.selectedCare,
                  items: [
                    'Medical Assistance',
                    'Meal Preparation',
                    'Bathing',
                    'Grooming',
                    'Exercise Assistance',
                    'Companionship'//
                  ]),
              MyTextField(
                heading: "Does the elder have any medical conditions ?",
                hint: "eg., Diabetes, Dementia etc...",
                controller: controller.medicalContionsController,
                errorMessage: null, // or provide an error message
                onChanged: (value) =>
                    controller.selectedMedicalContions.value = value,
                maxLines: 1, //
              ),
              MyTextField(
                heading: "Any Special Instruction",
                hint:
                    "Enter instructions : (eg - Favourite activities , dietary restrictions etc)",
                controller: controller.specialInstructionController,
                errorMessage: null, // or provide an error message
                onChanged: (value) =>
                    controller.specialInstruction.value = value,
                maxLines: 4, //
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24.0),
        child: CustomPrimaryButton(
            text: "Find a Service Partner",
            onTap: () {},
            isButtonEnabled: true.obs),
      ),
    );
  }
}
