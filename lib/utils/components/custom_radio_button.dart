// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
// import 'package:morp_app/utils/components/texts/my_poppins_text.dart';
//
// import '../../constants/app_sizer.dart';
//
// class CustomRadioButton extends StatelessWidget {
//   final String? heading;
//    String? selectedFrequency;
//   final List<String> list;
//    CustomRadioButton({super.key, this.heading, required this.list, required this.selectedFrequency});
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//     return Column(
//       children: [
//         heading == null ? Container() : MyPoppinText(
//           text: heading!,
//           fontWeight: FontWeight.w600,
//           fontSize: AppSizer.fontSize16,
//           textAlign: TextAlign.left,
//         ),
//         Column(
//           children: list
//               .map((option) => Row(
//             children: [
//               Radio(
//                 value: option,
//                 groupValue: selectedFrequency,
//                 onChanged: (value) => selectedFrequency = value!,
//               ),
//
//               MyPoppinText(
//                 text: option!,
//                 fontSize: AppSizer.fontSize16,
//                 fontWeight: FontWeight.w500,),
//             ],
//           )
//           )
//               .toList(),
//         ),
//
//         SizedBox(height: height * 0.02),
//       ]
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:morp_app/utils/components/texts/my_poppins_text.dart';
import '../../constants/app_sizer.dart';


class CustomRadioButton extends StatelessWidget {
  final String? heading;
  final RxString selectedFrequency; // Use RxString for reactive updates
  final List<String> list;

  CustomRadioButton({super.key, this.heading, required this.list, required this.selectedFrequency});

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
          children: list.map((option) => Obx(() => Row(
            children: [
              Radio<String>(
                value: option,
                groupValue: selectedFrequency.value, // Use the observable value
                onChanged: (value) {
                  selectedFrequency.value = value!; // Update the RxString
                },
              ),
              MyPoppinText(
                text: option,
                fontSize: AppSizer.fontSize16,
                fontWeight: FontWeight.w500,
              ),
            ],
          ))).toList(),
        ),

        SizedBox(height: height * 0.02),
      ],
    );
  }
}

