import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:morp_app/utils/components/texts/my_poppins_text.dart';
import '../../constants/app_sizer.dart';

class CustomCheckboxGroup extends StatelessWidget {
  final String? heading;
  final RxList<String> selectedOptions; // Reactive list to store selected values
  final List<String> options;

  CustomCheckboxGroup({
    super.key,
    this.heading,
    required this.options,
    required this.selectedOptions,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (heading != null)
          MyPoppinText(
            text: heading!,
            fontWeight: FontWeight.w600,
            fontSize: AppSizer.fontSize16,
            textAlign: TextAlign.left,
          ),
        SizedBox(height: height * 0.01),

        Column(
          children: options.map((option) => Obx(() {
            bool isChecked = selectedOptions.contains(option);
            return Row(
              children: [
                Checkbox(
                  value: isChecked,
                  onChanged: (bool? value) {
                    if (value == true) {
                      selectedOptions.add(option);
                    } else {
                      selectedOptions.remove(option);
                    }
                  },
                ),
                MyPoppinText(
                  text: option,
                  fontSize: AppSizer.fontSize16,
                  fontWeight: FontWeight.w500,
                ),
              ],
            );
          })).toList(),
        ),

        SizedBox(height: height * 0.02),
      ],
    );
  }
}
