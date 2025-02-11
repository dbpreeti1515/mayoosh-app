
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:morp_app/utils/components/custom_drop_down.dart';
import 'package:morp_app/utils/components/texts/my_poppins_text.dart';

import '../../../../constants/app_color.dart';
import '../../../../constants/app_sizer.dart';
import '../../../../constants/app_svgs.dart';
import '../../../../constants/route_constant.dart';
import '../../../../utils/components/buttons/custom_button.dart';
import '../../../../utils/components/custom_radio_button.dart';
import '../../../../utils/custom_app_bar.dart';
import '../../../../utils/custom_time_selector.dart';
import '../../../../utils/text_field/my_text_field.dart';
import '../../controller/update_booking_controller.dart';
import '../../controller/update_maid_controller.dart';
import '../widget/update_booking_card.dart';


class UpdateBookingScreen extends StatelessWidget {
  UpdateMaidController controller = Get.put(UpdateMaidController());
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: const CustomAppBar(
        title: "Booking Details",
        showBackButton: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             SizedBox(height: height*0.02,),
              Row(
                children: [
                  SvgPicture.asset(
                      AppSvg.maid,
                      height: height * 0.05,
                  ),
                  SizedBox(width: width*0.031,),
                  MyPoppinText22(text: "Maid", fontWeight: FontWeight.w600, ),
                  SizedBox(width: width*0.2,),
                  SvgPicture.asset(
                    AppSvg.contact_support,
                    height: height * 0.04,
                  ),
          
                ]
              ),
              SizedBox(height: height*0.01,),
              const UpdateBookingCard(
                profileImage: 'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=250',
                name: 'Anjali S.',
                jobTitle: 'Maid',
                price: '800',
                experience: '5+ years of experience',
                time: '10:00 AM',
                duration: '2-4 hours',
                rating: 4.8,
                completedJobs: 152,
                isCompleted: false,
              ),
              SizedBox(height: height * 0.02),
              MyPoppinText(text: "Service Details",fontSize: AppSizer.fontSize14, fontWeight: FontWeight.w600,  textDecoration: TextDecoration.underline, color: Colors.black.withOpacity(0.5),textAlign: TextAlign.start,),
              SizedBox(height: height * 0.03),
          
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

              CustomPrimaryButton(text: 'Find a Service Partner', onTap: (){}, isButtonEnabled: true.obs, horizontal:  width*0.07,),
              SizedBox(height: height * 0.02),
              CustomSecondaryButton(text: 'Service Complete',horizontal: width*0.07, onTap: (){},),
              SizedBox(height: height * 0.03),
            ],
          ),
        ),
      ),
    );
  }
}


