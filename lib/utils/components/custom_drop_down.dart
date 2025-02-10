import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:morp_app/utils/components/texts/my_poppins_text.dart';
import '../../constants/app_sizer.dart';

class CustomDropdown extends StatelessWidget {
  final String heading;
  final RxString selectedValue;
  final List<String> items;

  CustomDropdown({super.key, required this.heading, required this.selectedValue, required this.items});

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
        Container(
          padding: EdgeInsets.symmetric(horizontal: width * 0.042, vertical: height * 0.001),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.black45.withOpacity(0.1),
            ),
            borderRadius: BorderRadius.all(Radius.circular(width * 0.02)),
          ),
          width: double.infinity,
          child: Obx(() => DropdownButton<String>(
            isExpanded: true,
            value: selectedValue.value,
            onChanged: (newValue) => selectedValue.value = newValue!,
            items: items.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: MyPoppinText(text: value, fontSize: AppSizer.fontSize16, fontWeight: FontWeight.w500),
              );
            }).toList(),
            underline: SizedBox(), // Removes the default underline
            dropdownColor: Colors.white,
            icon: Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black45), // Unsolid bottom arrow icon
          )),
        ),
        SizedBox(height: width * 0.04,),
      ],
    );
  }
}