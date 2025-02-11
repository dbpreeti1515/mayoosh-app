
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:morp_app/features/dashboard/controller/cook_controller.dart';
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


class UpdateCookScreen extends StatelessWidget {
  CookController controller = Get.put(CookController());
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
                    MyPoppinText22(text: "Cook", fontWeight: FontWeight.w600, ),
                    SizedBox(width: width*0.2,),
                    SvgPicture.asset(
                      AppSvg.contact_support,
                      height: height * 0.04,
                    ),

                  ]
              ),
              SizedBox(height: height*0.01,),
              UpdateBookingCard(
                profileImage: 'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=250',
                name: 'Karan',
                jobTitle: 'Cook',
                price: '1200',
                experience: '2+ years of experience',
                time: '11:00 AM',
                duration: '1-2 hours',
                rating: 4.8,
                completedJobs: 152,
                isCompleted: false,
                onTap: (){

                },
              ),
              SizedBox(height: height * 0.02),
              MyPoppinText(text: "Service Details",fontSize: AppSizer.fontSize14, fontWeight: FontWeight.w600,  textDecoration: TextDecoration.underline, color: Colors.black.withOpacity(0.5),textAlign: TextAlign.start,),
              SizedBox(height: height * 0.03),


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


