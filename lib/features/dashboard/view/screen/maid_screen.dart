import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../constants/app_color.dart';
import '../../../../constants/app_sizer.dart';
import '../../../../utils/components/texts/my_poppins_text.dart';
import '../../../../utils/custom_app_bar.dart';
import '../../controller/maid_controller.dart';

class MaidScreen extends StatelessWidget {
  final MaidController controller = Get.put(MaidController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: CustomAppBar(
        title: "Maid Service",
        showBackButton: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.02),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // Cleaning Frequency Selection
              MyPoppinText(
                text: controller.texts["cleaning_frequency"]!,
                fontWeight: FontWeight.w600,
                fontSize: AppSizer.fontSize16,
                textAlign: TextAlign.left,
              ),
              Column(
                children: ["daily", "weekly", "biweekly", "monthly", "custom"]
                    .map((option) => Obx(() => Row(
                  children: [
                    Radio(
                      value: option,
                      groupValue: controller.selectedFrequency.value,
                      onChanged: (value) => controller.selectedFrequency.value = value!,
                    ),
                    MyPoppinText(
                      text: controller.texts[option]!,
                      fontSize: AppSizer.fontSize14,
                      fontWeight: FontWeight.w500,),
                  ],
                )))
                    .toList(),
              ),

              SizedBox(height: height * 0.02),

              // Room Selection
              MyPoppinText(
                text: controller.texts["rooms_question"]!,
                fontWeight: FontWeight.w600,
                fontSize: AppSizer.fontSize16,
              ),
              SizedBox(
                width: double.infinity,
                child: Obx(() => DropdownButton<String>(
                  isExpanded: true,
                  value: controller.selectedRooms.value,
                  onChanged: (newValue) => controller.selectedRooms.value = newValue!,
                  items: [
                    "1-2 rooms",
                    "3-4 rooms",
                    "5-6 rooms",
                    "7+ rooms"
                  ].map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: MyPoppinText(text: value, fontSize: AppSizer.fontSize14, fontWeight: FontWeight.w500,),
                    );
                  }).toList(),
                )),
              ),

              SizedBox(height: height * 0.02),

              // Time Selection
              MyPoppinText(
                text: controller.texts["time_question"]!,
                fontWeight: FontWeight.w600,
                fontSize: AppSizer.fontSize16,
              ),
              ElevatedButton(
                onPressed: () async {
                  TimeOfDay? picked = await showTimePicker(
                      context: context, initialTime: TimeOfDay.now());
                  if (picked != null) {
                    controller.selectedTime.value = "${picked.hour}:${picked.minute}";
                  }
                },
                child: Obx(() => MyPoppinText(
                  text: controller.selectedTime.value.isEmpty ? "Select Time" : controller.selectedTime.value,
                  fontSize: AppSizer.fontSize14,
                )),
              ),

              SizedBox(height: height * 0.02),

              // Cleaning Duration Selection
              MyPoppinText(
                text: controller.texts["duration_question"]!,
                fontWeight: FontWeight.w600,
                fontSize: AppSizer.fontSize16,
              ),
              SizedBox(
                width: double.infinity,
                child: Obx(() => DropdownButton<String>(
                  isExpanded: true,
                  value: controller.selectedDuration.value,
                  onChanged: (newValue) => controller.selectedDuration.value = newValue!,
                  items: [
                    "Select duration",
                    "Half an hour",
                    "1-2 hours",
                    "3-4 hours",
                    "5-6 hours",
                    "7+ hours"
                  ].map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: MyPoppinText(text: value, fontSize: AppSizer.fontSize14),
                    );
                  }).toList(),
                )),
              ),

              SizedBox(height: height * 0.02),

              // Bathroom Cleaning Checkbox (Tightly Spaced)
              Obx(() => Row(
                children: [
                  Checkbox(
                    value: controller.includeBathroom.value,
                    onChanged: (value) => controller.includeBathroom.value = value!,
                  ),
                  MyPoppinText(
                    text: controller.texts["include_bathroom"]!,
                    fontSize: AppSizer.fontSize14,
                  ),
                ],
              )),

              // Number of Bathrooms
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyPoppinText(
                    text: controller.texts["bathrooms"]!,
                    fontSize: AppSizer.fontSize14,
                  ),
                  Row(
                    children: [
                      IconButton(
                          icon: Icon(Icons.remove, color: AppColor.primaryColor),
                          onPressed: () {
                            if (controller.bathroomCount.value > 0) {
                              controller.bathroomCount.value--;
                            }
                          }),
                      Obx(() => MyPoppinText(
                        text: "${controller.bathroomCount.value}",
                        fontSize: AppSizer.fontSize14,
                      )),
                      IconButton(
                          icon: Icon(Icons.add, color: AppColor.primaryColor),
                          onPressed: () => controller.bathroomCount.value++),
                    ],
                  )
                ],
              ),

              SizedBox(height: height * 0.02),

              // Special Instructions
              MyPoppinText(
                text: controller.texts["special_instruction"]!,
                fontWeight: FontWeight.w600,
                fontSize: AppSizer.fontSize16,
              ),
              TextField(
                onChanged: (value) => controller.specialInstruction.value = value,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Enter instructions",
                ),
              ),

              SizedBox(height: height * 0.03),

              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Handle form submission
                    print("Form Submitted!");
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.primaryColor,
                      padding: EdgeInsets.symmetric(vertical: height * 0.02)),
                  child: MyPoppinText(
                    text: controller.texts["find_partner"]!,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: AppSizer.fontSize16,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
