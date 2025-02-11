
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:morp_app/features/dashboard/controller/cook_controller.dart';
import 'package:morp_app/features/dashboard/controller/driver_controller.dart';
import 'package:morp_app/utils/components/buttons/custom_button.dart';
import 'package:morp_app/utils/components/custom_drop_down.dart';
import 'package:morp_app/utils/custom_checkbox_group.dart';
import '../../../../constants/app_color.dart';
import '../../../../constants/app_sizer.dart';
import '../../../../utils/components/custom_radio_button.dart';
import '../../../../utils/components/texts/my_poppins_text.dart';
import '../../../../utils/custom_app_bar.dart';
import '../../../../utils/custom_date_picker.dart';
import '../../../../utils/custom_time_selector.dart';
import '../../../../utils/text_field/my_text_field.dart';
import '../../controller/maid_controller.dart';
import '../../controller/nanny_controller.dart';

class NannyScreen extends StatelessWidget {
  final NannyController controller = Get.put(NannyController());


  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: const CustomAppBar(
        title: "Nanny",
        showBackButton: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.02),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              CustomDropdown(heading: "Age of the child/children : ", selectedValue: controller.selectedAgeOfChild, items: [
                "Infant (0-1)",
                "Toddler (1-3)",
                "Preschool (3-5)",
                "School Age (6-10)"
              ]),

              CustomRadioButton(
                list: ["Full-time Care" , "Part-time Care" , "On-call Care", "Overnight Stay"],
                heading: 'What kind of service is required ?',
                selectedFrequency: controller.selectedKindOfService, // ✅ Pass RxString directly
              ),

              CustomDropdown(heading: "Frequency of service needed : ", selectedValue: controller.selectedFrequency, items: [
                "Daily", "Weekly", "Monthly","Bi-weekly", "Monthly", "Custom"
              ]),

              CustomCheckboxGroup(
                options: ["Cooking Meals", "Homework Help", "Laundry", "Playing/Educational Activities"],
                heading: 'Additional responsibilities:',
                selectedOptions: controller.selectedResponsibilities, // ✅ Pass RxList<String>
              ),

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
        child: CustomPrimaryButton(text: "Find a Service Partner", onTap: (){}, isButtonEnabled: true.obs),
      ),
    );
  }
}


