import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../constants/app_color.dart';
import '../../../../../constants/app_sizer.dart';
import '../../../../../utils/components/buttons/custom_button.dart';
import '../../../../../utils/components/custom_image_view.dart';
import '../../../../../utils/components/texts/my_poppin_rich_text.dart';
import '../../../../../utils/components/texts/my_poppins_text.dart';

class BookingCard extends StatelessWidget {
  final String profileImage;
  final String name;
  final String jobTitle;
  final String price;
  final String experience;
  final String time;
  final String duration;
  final double rating;
  final int completedJobs;
  final bool isCompleted;
  final VoidCallback? onTap;

  const BookingCard({
    required this.profileImage,
    required this.name,
    required this.jobTitle,
    required this.price,
    required this.experience,
    required this.time,
    required this.duration,
    required this.rating,
    required this.completedJobs,
    required this.isCompleted,
     this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return GestureDetector(
      onTap: onTap ?? (){},
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.0),
            color: isCompleted ? Colors.grey.shade50 : Colors.white,
            border: Border.all(
              color: isCompleted ? AppColor.primaryColor : AppColor.grey.withOpacity(0.5),
            )
        ),
        // elevation: 2,
        margin: EdgeInsets.symmetric(vertical: 8.0),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomeImageview(imageUrl: profileImage ,size: width*0.05),
                  SizedBox(width: width * 0.04),
                  MyPoppinText16(
                    text :  '$name - $jobTitle',
                    fontWeight: FontWeight.w600,
                  ),
                  Spacer(),
                  MyPoppinRichText(firstText: "₹$price",highlightedText : ' /month', firstTextColor: AppColor.primaryColor,highlightedTextColor: Colors.black, fontWeight: FontWeight.w500, fontSize: AppSizer.fontSize16,),

                ],
              ),
              SizedBox(height: height * 0.01),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyPoppinText12(text: experience),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange, size: width * 0.04),
                      SizedBox(width: width * 0.01),
                      MyPoppinText12(text : '$rating ($completedJobs jobs completed)'),
                    ],
                  ),
                ],
              ),
              SizedBox(height: height * 0.01),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyPoppinRichText(firstText: "Time :  ",highlightedText : time, firstTextColor: Colors.black,highlightedTextColor:  Colors.black, fontWeight1: FontWeight.w500,fontWeight2 : FontWeight.normal, fontSize:  AppSizer.fontSize12,),
                  MyPoppinRichText(firstText: "Duration :  ",highlightedText : duration, firstTextColor: Colors.black,highlightedTextColor:  Colors.black, fontWeight1: FontWeight.w500,fontWeight2 : FontWeight.normal, fontSize:  AppSizer.fontSize12,),
                ],
              ),
              SizedBox(height: height * 0.019),
              isCompleted
                  ? Column(
                children: [
                  MyPoppinText(
                    text:  'Service Completed! Leave a review.',
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(height: height * 0.01),
                  CustomPrimaryButton(text: "Rate Your Experience", onTap: (){}, isButtonEnabled: true.obs),
                ],
              )
                  : Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Spacer(),
                  CustomButton3(text: "Update Booking", onTap: (){}),
                  SizedBox(width: width * 0.04),
                  CustomButton3(text: "Cancel Booking", onTap: (){}),
                  Spacer(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}