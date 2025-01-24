import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:morp_app/utils/components/screen_block.dart';
import '../../../../utils/components/buttons/custom_button.dart';
import '../../controllers/otp_controller.dart';

class OtpScreen extends StatelessWidget {
  OtpScreen({super.key});

  final OtpController controller = Get.put(OtpController());

  @override
  Widget build(BuildContext context) {

    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Obx(
        ()=> BlockingScreen(isBlocking: controller.isBlocking.value, child:  Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.02,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: height * 0.1),
              Text(
                "Verify Your Phone Number",
                style: TextStyle(
                  fontSize: width * 0.05,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: height * 0.01),
              Text(
                "Enter the 4-digit code sent to your Contact Number to verify your account.",
                style: TextStyle(
                  fontSize: width * 0.035,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: height * 0.03),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  4,
                      (index) => Container(
                    width: width * 0.18,
                    height: width * 0.18,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(width * 0.02),
                    ),
                    child: Center(
                      child: TextField(
                        controller: controller.otpControllers[index],
                        focusNode: controller.otpFocusNodes[index],
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        maxLength: 1,
                        style: TextStyle(fontSize: width * 0.045),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          counterText: "",
                        ),
                        onChanged: (value) {

                          if (value.isNotEmpty && index < 3) {
                            // Move focus to the next text field
                            FocusScope.of(context)
                                .requestFocus(controller.otpFocusNodes[index + 1]);
                          } else if (value.isNotEmpty && index == 3) {
                            // Remove focus after the last text field
                            controller.isButtonEnabled.value = true;
                            FocusScope.of(context).unfocus();
                          }
                        },
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: height * 0.04),
              SizedBox(
                width: double.infinity,
                height: height * 0.07,
                child:  CustomPrimaryButton(
                  text: "Verify",
                  onTap: controller.isButtonEnabled.value ? () => controller.handleSubmit(context) : (){},
                  isButtonEnabled: controller.isButtonEnabled,
                ),
              ),
            ],
          ),
        ),
      )),
    );

  }
}
