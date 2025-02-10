import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import '../constants/app_sizer.dart';
import 'components/texts/my_poppins_text.dart';

class CustomTimeSelector extends StatelessWidget {
  final String heading;
  final RxString selectedTime;

  CustomTimeSelector({super.key, required this.heading, required this.selectedTime});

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
            TimeOfDay? picked = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.now(),
            );
            if (picked != null) {
              selectedTime.value = "${picked.hour}:${picked.minute}";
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
              text: selectedTime.value.isEmpty ? "Select Time" : selectedTime.value,
              fontSize: AppSizer.fontSize16,
              fontWeight: FontWeight.w500,
              textAlign: TextAlign.start,
            )),
          ),
        ),
        SizedBox(height: width * 0.04,),
      ],
    );
  }
}