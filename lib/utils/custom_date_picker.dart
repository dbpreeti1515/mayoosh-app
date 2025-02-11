import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_sizer.dart';
import 'components/texts/my_poppins_text.dart';

class CustomDateSelector extends StatelessWidget {
  final String heading;
  final RxString selectedDate;

  CustomDateSelector({super.key, required this.heading, required this.selectedDate});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyPoppinText(
          text: heading,
          fontWeight: FontWeight.w600,
          fontSize: AppSizer.fontSize16,
        ),
        SizedBox(height: height * 0.01),
        InkWell(
          onTap: () async {
            DateTime? picked = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime(2100),
            );
            if (picked != null) {
              selectedDate.value = "${picked.day}/${picked.month}/${picked.year}";
            }
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: width * 0.032, vertical: height * 0.015),
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.black45.withOpacity(0.1),
              ),
              borderRadius: BorderRadius.all(Radius.circular(width * 0.02)),
            ),
            width: double.infinity,
            child: Obx(() => MyPoppinText(
              text: selectedDate.value.isEmpty ? "Select Date" : selectedDate.value,
              fontSize: AppSizer.fontSize16,
              fontWeight: FontWeight.w500,
              textAlign: TextAlign.start,
            )),
          ),
        ),
        SizedBox(height: width * 0.04),
      ],
    );
  }
}
