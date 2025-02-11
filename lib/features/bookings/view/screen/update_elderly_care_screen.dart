
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:morp_app/features/dashboard/controller/cook_controller.dart';
import 'package:morp_app/features/dashboard/controller/elderly_care_controller.dart';
import 'package:morp_app/features/dashboard/controller/pet_controller.dart';
import 'package:morp_app/utils/components/buttons/custom_button.dart';
import 'package:morp_app/utils/components/custom_drop_down.dart';
import '../../../../constants/app_sizer.dart';
import '../../../../constants/app_svgs.dart';
import '../../../../utils/components/custom_radio_button.dart';
import '../../../../utils/components/texts/my_poppins_text.dart';
import '../../../../utils/custom_app_bar.dart';
import '../../../../utils/custom_time_selector.dart';
import '../../../../utils/text_field/my_text_field.dart';
import '../widget/update_booking_card.dart';

class UpdateElderlyCareScreen extends StatelessWidget {
  ElderlyCareController controller = Get.put(ElderlyCareController());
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
                    MyPoppinText20(text: "Elderly Care", fontWeight: FontWeight.w600, ),
                    SizedBox(width: width*0.05,),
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
            jobTitle: '',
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


