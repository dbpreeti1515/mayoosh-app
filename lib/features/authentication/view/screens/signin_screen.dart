import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:morp_app/utils/components/buttons/custom_button.dart';
import 'package:morp_app/utils/components/screen_block.dart';

import '../../../../constants/app_color.dart';
import '../../../../constants/app_svgs.dart';
import '../../../../constants/app_text.dart';
import '../../../../constants/route_constant.dart';
import '../../controllers/signin_controller.dart';
import '../../controllers/signup_controller.dart';
import '../widgets/my_text_field.dart';


class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SignInController controller = Get.put(SignInController());
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Obx(
      () {
        return BlockingScreen(isBlocking: controller.isLoading.value, child:  Scaffold(
          backgroundColor: Colors.white,
          resizeToAvoidBottomInset: true,
          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: height * 0.2),
                      Center(
                        child: SvgPicture.asset(
                          AppSvg.logo,
                          width: width * 0.5,
                          height: height * 0.1,
                        ),
                      ),
                      SizedBox(height: height * 0.05),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppText.welcome,
                              style: TextStyle(
                                fontSize: width * 0.06,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: height * 0.005),
                            Text(
                              AppText.sign_in_to_continue,
                              style: TextStyle(
                                fontSize: width * 0.04,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: height * 0.03),

                      // Contact Number Text Field
                      Obx(
                            () => MyTextField(
                          controller: controller.contactController,
                          label: "Contact Number",
                          icon: AppSvg.phone2,
                          keyboardType: TextInputType.phone,
                          width: width,
                          errorText: controller.contactError.value,
                        ),
                      ),
                      SizedBox(height: height * 0.03),


                      CustomPrimaryButton(
                        text: "Send Otp",
                        onTap: controller.isButtonEnabled.value ? () => controller.signIn(context) : (){},
                        isButtonEnabled: controller.isButtonEnabled,
                      ),
                      

                    ],
                  ),
                ),
              ),
              // "I'm already a member, Sign In" centered at the bottom
              Padding(
                padding: EdgeInsets.only(bottom: height * 0.03),
                child: GestureDetector(
                  onTap: () {
                    context.push(AppRoutes.signup_screen);
                  },
                  child: Text.rich(
                    TextSpan(
                      text: AppText.new_here,
                      style: TextStyle(color: Colors.black87, fontSize: width * 0.04),
                      children:  const [
                        TextSpan(
                          text: AppText.sign_up,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
      }
    );
  }
}
