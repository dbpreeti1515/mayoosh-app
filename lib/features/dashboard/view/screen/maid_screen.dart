// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../../../../constants/app_color.dart';
// import '../../../../constants/app_sizer.dart';
// import '../../../../utils/components/texts/my_poppins_text.dart';
// import '../../../../utils/custom_app_bar.dart';
// import '../../controller/maid_controller.dart';
//
// class MaidScreen extends StatelessWidget {
//   final MaidController controller = Get.put(MaidController());
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       appBar: const CustomAppBar(
//         title: "Maid Service",
//         showBackButton: true,
//       ),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.02),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//
//             children: [
//               // Cleaning Frequency Selection
//               MyPoppinText(
//                 text: controller.texts["cleaning_frequency"]!,
//                 fontWeight: FontWeight.w600,
//                 fontSize: AppSizer.fontSize16,
//                 textAlign: TextAlign.left,
//               ),
//               Column(
//                 children: ["daily", "weekly", "biweekly", "monthly", "custom"]
//                     .map((option) => Obx(() => Row(
//                   children: [
//                     Radio(
//                       value: option,
//                       groupValue: controller.selectedFrequency.value,
//                       onChanged: (value) => controller.selectedFrequency.value = value!,
//                     ),
//                     MyPoppinText(
//                       text: controller.texts[option]!,
//                       fontSize: AppSizer.fontSize14,
//                       fontWeight: FontWeight.w500,),
//                   ],
//                 )))
//                     .toList(),
//               ),
//
//               SizedBox(height: height * 0.02),
//
//               // Room Selection
//               MyPoppinText(
//                 text: controller.texts["rooms_question"]!,
//                 fontWeight: FontWeight.w600,
//                 fontSize: AppSizer.fontSize16,
//               ),
//               SizedBox(height: height*0.01,),
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: width * 0.042, vertical: height * 0.001),
//                 decoration: BoxDecoration(
//                   border: Border.all(
//                     color: Colors.black45.withOpacity(0.1),
//                   ),
//                   borderRadius: BorderRadius.all(Radius.circular(width * 0.02)),
//                 ),
//                 width: double.infinity,
//                 child: Obx(() => DropdownButton<String>(
//                   isExpanded: true,
//                   value: controller.selectedRooms.value,
//                   onChanged: (newValue) => controller.selectedRooms.value = newValue!,
//                   items: [
//                     "1-2 rooms",
//                     "3-4 rooms",
//                     "5-6 rooms",
//                     "7+ rooms"
//                   ].map<DropdownMenuItem<String>>((String value) {
//                     return DropdownMenuItem<String>(
//
//                       value: value,
//                       child: MyPoppinText(text: value, fontSize: AppSizer.fontSize16, fontWeight: FontWeight.w500),
//                     );
//                   }).toList(),
//                   underline: SizedBox(), // Removes the default underline
//                   dropdownColor: Colors.white,
//                   icon: Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black45), // Unsolid bottom arrow icon
//                 )),
//               ),
//
//               SizedBox(height: height * 0.02),
//
//               // Time Selection
//               MyPoppinText(
//                 text: controller.texts["time_question"]!,
//                 fontWeight: FontWeight.w600,
//                 fontSize: AppSizer.fontSize16,
//               ),
//               SizedBox(height: height * 0.01),
//               InkWell(
//                 onTap: () async {
//                   TimeOfDay? picked = await showTimePicker(
//                       context: context, initialTime: TimeOfDay.now());
//                   if (picked != null) {
//                     controller.selectedTime.value = "${picked.hour}:${picked.minute}";
//                   }
//                 },
//                 child: Container(
//                   padding: EdgeInsets.symmetric(horizontal: width * 0.032, vertical: height * 0.015),
//                   decoration: BoxDecoration(
//                     border: Border.all(
//                       color: Colors.black45.withOpacity(0.1),
//                     ),
//                     borderRadius: BorderRadius.all(Radius.circular(width * 0.02)),
//                   ),
//                   width: double.infinity,
//                   child: Obx(() => MyPoppinText(
//                     text: controller.selectedTime.value.isEmpty ? "Select Time" : controller.selectedTime.value,
//                     fontSize: AppSizer.fontSize16, fontWeight: FontWeight.w500,
//                     textAlign: TextAlign.start,//
//                   )),
//                 ),
//               ),
//
//               SizedBox(height: height * 0.02),
//
//               // Cleaning Duration Selection
//               MyPoppinText(
//                 text: controller.texts["duration_question"]!,
//                 fontWeight: FontWeight.w600,
//                 fontSize: AppSizer.fontSize16,
//               ),
//               SizedBox(height: width * 0.01,),
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: width * 0.042, vertical: height * 0.001),
//                 decoration: BoxDecoration(
//                   border: Border.all(
//                     color: Colors.black45.withOpacity(0.1),
//                   ),
//                   borderRadius: BorderRadius.all(Radius.circular(width * 0.02)),
//                 ),
//                 width: double.infinity,
//                 child: Obx(() => DropdownButton<String>(
//                   isExpanded: true,
//                   value: controller.selectedDuration.value,
//                   onChanged: (newValue) => controller.selectedDuration.value = newValue!,
//                   items: [
//                     "Select duration",
//                     "Half an hour",
//                     "1-2 hours",
//                     "3-4 hours",
//                     "5-6 hours",
//                     "7+ hours"
//                   ].map<DropdownMenuItem<String>>((String value) {
//                     return DropdownMenuItem<String>(
//
//                       value: value,
//                       child: MyPoppinText(text: value, fontSize: AppSizer.fontSize16, fontWeight: FontWeight.w500),
//                     );
//                   }).toList(),
//                   underline: SizedBox(), // Removes the default underline
//                   dropdownColor: Colors.white,
//                   icon: Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black45), // Unsolid bottom arrow icon
//                 )),
//               ),
//
//               SizedBox(height: height * 0.02),
//               // Bathroom Cleaning Checkbox (Tightly Spaced)
//
//               Obx(() => Row(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//                   Checkbox(
//                     value: controller.includeBathroom.value,
//                     onChanged: (value) => controller.includeBathroom.value = value!,
//                     activeColor: Colors.black,
//                     fillColor: WidgetStateProperty.all(AppColor.white),
//                     checkColor: Colors.black,
//                     focusColor: Colors.black,
//                     hoverColor: Colors.black,
//                   ),
//                   MyPoppinText(
//                     text: controller.texts["include_bathroom"]!,
//                     fontSize: AppSizer.fontSize16,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ],
//               )),
//
//               // Number of Bathrooms
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   MyPoppinText(
//                     text: controller.texts["bathrooms"]!,
//                     fontSize: AppSizer.fontSize16,
//                     fontWeight: FontWeight.w600,
//                   ),
//                   Row(
//                     children: [
//                       IconButton(
//                           icon: Icon(Icons.remove, color: AppColor.black),
//                           onPressed: () {
//                             if (controller.bathroomCount.value > 0) {
//                               controller.bathroomCount.value--;
//                             }
//                           }),
//                       Obx(() => MyPoppinText(
//                         text: "${controller.bathroomCount.value}",
//                         fontSize: AppSizer.fontSize16,
//                         fontWeight: FontWeight.w500,
//                         color: Colors.black,
//                       )),
//                       IconButton(
//                           icon: Icon(Icons.add, color: AppColor.black),
//                           onPressed: () => controller.bathroomCount.value++),
//                     ],
//                   )
//                 ],
//               ),
//
//               SizedBox(height: height * 0.02),
//
//               // Special Instructions
//               MyPoppinText(
//                 text: controller.texts["special_instruction"]!,
//                 fontWeight: FontWeight.w600,
//                 fontSize: AppSizer.fontSize16,
//               ),
//               SizedBox(height: height * 0.01,),
//               TextField(
//                 maxLines: 4,
//                 onChanged: (value) => controller.specialInstruction.value = value,
//                 decoration: InputDecoration(
//                   focusedBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(width * 0.03),
//                     borderSide: BorderSide(color: AppColor.custom_border_color), // Same color for focused state
//                   ),
//                   enabledBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(width * 0.03),
//                     borderSide: BorderSide(color: AppColor.custom_border_color), // Same color for enabled state
//                   ),
//                   border: OutlineInputBorder(borderRadius: BorderRadius.circular(width * 0.03), borderSide: BorderSide(color: AppColor.custom_border_color)),
//                   contentPadding: EdgeInsets.symmetric(horizontal: width * 0.042, vertical: height * 0.02),
//                   hintText: "Enter instructions : (eg - We have pets)",
//                 ),
//               ),
//
//               SizedBox(height: height * 0.03),
//
//               // Submit Button
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     // Handle form submission
//                     print("Form Submitted!");
//                   },
//                   style: ElevatedButton.styleFrom(
//                       backgroundColor: AppColor.primaryColor,
//                       padding: EdgeInsets.symmetric(vertical: height * 0.02)),
//                   child: MyPoppinText(
//                     text: controller.texts["find_partner"]!,
//                     color: Colors.white,
//                     fontWeight: FontWeight.w600,
//                     fontSize: AppSizer.fontSize16,
//                   ),
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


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
              // Cleaning Frequency Selection
              // Obx(
              //         () {
              //       controller.selectedFrequency.value ;
              //       return CustomRadioButton(
              //         list: ["Daily", "Weekly", "Biweekly", "Monthly", "Custom"],
              //         heading: 'How often do you need cleaning?',
              //         selectedFrequency: controller.selectedFrequency, // ✅ Pass RxString directly
              //       );
              //
              //         }
              // ),

              // Room Selection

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

              // Special Instructions
              MyPoppinText(
                text: controller.texts["special_instruction"]!,
                fontWeight: FontWeight.w600,
                fontSize: AppSizer.fontSize16,
              ),
              SizedBox(height: height * 0.01,),
              TextField(
                maxLines: 4,
                onChanged: (value) => controller.specialInstruction.value = value,
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(width * 0.03),
                    borderSide: BorderSide(color: AppColor.custom_border_color), // Same color for focused state
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(width * 0.03),
                    borderSide: BorderSide(color: AppColor.custom_border_color), // Same color for enabled state
                  ),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(width * 0.03), borderSide: BorderSide(color: AppColor.custom_border_color)),
                  contentPadding: EdgeInsets.symmetric(horizontal: width * 0.042, vertical: height * 0.02),
                  hintText: "Enter instructions : (eg - We have pets)",
                ),
              ),

              SizedBox(height: height * 0.03),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomPrimaryButton(text: controller.texts["find_partner"]!, onTap: (){}, isButtonEnabled: true.obs),
    );
  }
}


