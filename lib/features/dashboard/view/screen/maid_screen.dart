
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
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

class MaidScreen extends StatelessWidget {
  final MaidController controller = Get.put(MaidController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: const CustomAppBar(
        title: "Maid Service",
        showBackButton: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.02),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [


            CustomRadioButton(
            list: ["Daily", "Weekly", "Biweekly", "Monthly", "Custom"],
            heading: 'How often do you need cleaning?',
            selectedFrequency: controller.selectedFrequency, // ✅ Pass RxString directly
          ),

            CustomDropdown(heading: "How many rooms are in your home ?", selectedValue: controller.selectedRooms, items: [
                "1-2 rooms",
                "3-4 rooms",
                "5-6 rooms",
                "7+ rooms"
              ]),

            CustomTimeSelector(heading : controller.texts['time_question']! , selectedTime: controller.selectedTime, )  ,

            CustomDropdown(
                items: [
                  "Select duration",
                  "Half an hour",
                  "1-2 hours",
                  "3-4 hours",
                  "5-6 hours",
                  "7+ hours"
                ],
                heading: controller.texts["duration_question"]!,
                selectedValue: controller.selectedDuration, // ✅ Pass RxString directly
              ),

              SizedBox(height: height * 0.02),
              // Bathroom Cleaning Checkbox (Tightly Spaced)

              Obx(() => Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Checkbox(
                    value: controller.includeBathroom.value,
                    onChanged: (value) => controller.includeBathroom.value = value!,
                    activeColor: Colors.black,
                    fillColor: WidgetStateProperty.all(AppColor.white),
                    checkColor: Colors.black,
                    focusColor: Colors.black,
                    hoverColor: Colors.black,
                  ),
                  MyPoppinText(
                    text: controller.texts["include_bathroom"]!,
                    fontSize: AppSizer.fontSize16,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              )),

              // Number of Bathrooms
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyPoppinText(
                    text: controller.texts["bathrooms"]!,
                    fontSize: AppSizer.fontSize16,
                    fontWeight: FontWeight.w600,
                  ),
                  Row(
                    children: [
                      IconButton(
                          icon: Icon(Icons.remove, color: AppColor.black),
                          onPressed: () {
                            if (controller.bathroomCount.value > 0) {
                              controller.bathroomCount.value--;
                            }
                          }),
                      Obx(() => MyPoppinText(
                        text: "${controller.bathroomCount.value}",
                        fontSize: AppSizer.fontSize16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      )),
                      IconButton(
                          icon: Icon(Icons.add, color: AppColor.black),
                          onPressed: () => controller.bathroomCount.value++),
                    ],
                  )
                ],
              ),

              SizedBox(height: height * 0.02),

              MyTextField(
                heading: "Any Special Instruction",
                hint: "Enter instructions : (eg - We have pets)",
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
        child: CustomPrimaryButton(text: controller.texts["find_partner"]!, onTap: (){}, isButtonEnabled: true.obs),
      ),
    );
  }
}


