// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:morp_app/constants/texts/my_poppins_text.dart';
// import '../../../constants/svgs/app_svgs.dart';
// import '../controller/signup_controller.dart';
//
// class SignUpScreen extends StatelessWidget {
//   const SignUpScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final SignUpController controller = Get.put(SignUpController());
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       resizeToAvoidBottomInset: true,
//       body: Column(
//         children: [
//           Expanded(
//             child: SingleChildScrollView(
//               padding: EdgeInsets.symmetric(horizontal: width * 0.05),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   SizedBox(height: height * 0.2),
//                   Center(
//                     child: SvgPicture.asset(
//                       AppSvg.logo,
//                       width: width * 0.5,
//                       height: height * 0.1,
//                     ),
//                   ),
//                   SizedBox(height: height * 0.05),
//                   Align(
//                     alignment: Alignment.centerLeft,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Text(
//                         //   "Create Account,",
//                         //   style: TextStyle(
//                         //     fontSize: width * 0.06,
//                         //     fontWeight: FontWeight.bold,
//                         //     color: Colors.black87,
//                         //   ),
//                         // ),
//                         MyHeadingTextPoppins(text: "Create Account"),
//                         SizedBox(height: height * 0.005),
//                         MySubHeadingTextPoppins(text: "Sign Up to get started!")
//                         // Text(
//                         //   "Sign Up to get started!",
//                         //   style: TextStyle(
//                         //     fontSize: width * 0.04,
//                         //     color: Colors.grey,
//                         //   ),
//                         // ),
//                       ],
//                     ),
//                   ),
//                   SizedBox(height: height * 0.03),
//
//                   // Full Name Text Field
//                   buildTextField(
//                     controller: controller.nameController,
//                     label: "Full Name",
//                     icon: AppSvg.person,
//                     width: width,
//                   ),
//                   SizedBox(height: height * 0.03),
//
//                   // Contact Number Text Field
//                   buildTextField(
//                     controller: controller.contactController,
//                     label: "Contact Number",
//                     icon: AppSvg.phone2,
//                     keyboardType: TextInputType.phone,
//                     width: width,
//                   ),
//                   SizedBox(height: height * 0.03),
//
//                   // Sign Up Button
//                   GestureDetector(
//                     onTap: controller.signUp,
//                     child: Container(
//                       width: width * 0.9,
//                       height: height * 0.07,
//                       decoration: BoxDecoration(
//                         gradient: const LinearGradient(
//                           colors: [Color(0xFFFF7043), Color(0xFFFFA726)],
//                           begin: Alignment.centerLeft,
//                           end: Alignment.centerRight,
//                         ),
//                         borderRadius: BorderRadius.circular(width * 0.02),
//                       ),
//                       child: Center(
//                         child: Text(
//                           "Sign Up",
//                           style: TextStyle(
//                             fontSize: width * 0.045,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           // "I'm already a member, Sign In" centered at the bottom
//           Padding(
//             padding: EdgeInsets.only(bottom: height * 0.03),
//             child: GestureDetector(
//               onTap: () {
//                 Get.toNamed('/signIn'); // Example navigation
//               },
//               child: Text.rich(
//                 TextSpan(
//                   text: "I’m already a member, ",
//                   style: TextStyle(color: Colors.black87, fontSize: width * 0.04),
//                   children: const [
//                     TextSpan(
//                       text: "Sign In",
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color: Colors.orange,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget buildTextField({
//     required TextEditingController controller,
//     required String label,
//     required String icon,
//     TextInputType keyboardType = TextInputType.text,
//     required double width,
//   }) {
//     return Container(
//       width: double.infinity,
//       height: 62,
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.black),
//         borderRadius: BorderRadius.circular(width * 0.02),
//       ),
//       child: TextField(
//         controller: controller,
//         style: const TextStyle(color: Colors.black),
//         keyboardType: keyboardType,
//         decoration: InputDecoration(
//           labelText: label,
//           labelStyle: const TextStyle(color: Colors.black),
//           contentPadding: const EdgeInsets.only(left: 45, right: 10, top: 10),
//           border: InputBorder.none,
//           prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
//           prefixIcon: Padding(
//             padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
//             child: SvgPicture.asset(
//               icon,
//               width: 40,
//               height: 46,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:morp_app/constants/route_constant.dart';
import 'package:morp_app/features/authentication/view/screens/signin_screen.dart';
import '../../../../constants/app_color.dart';
import '../../../../constants/app_svgs.dart';
import '../../../../constants/app_text.dart';
import '../../../../utils/components/buttons/custom_button.dart';
import '../../../../utils/components/screen_block.dart';
import '../../controllers/signup_controller.dart';
import '../widgets/my_text_field.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SignUpController controller = Get.put(SignUpController());
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Obx(
            ()  {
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
                              "Create Account,",
                              style: TextStyle(
                                fontSize: width * 0.06,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: height * 0.005),
                            Text(
                              "Sign Up to get started!",
                              style: TextStyle(
                                fontSize: width * 0.04,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: height * 0.03),

                      // Full Name Text Field
                      Obx(
                            () => MyTextField(
                          controller: controller.nameController,
                          label: "Full Name",
                          icon: AppSvg.person,
                          width: width,
                          errorText: controller.nameError.value,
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

                      // Sign Up Button
                      CustomPrimaryButton(text: "Sign Up", onTap:  controller.isButtonEnabled.value
                          ?() => controller.signUp(context)
                          : (){  }, isButtonEnabled: controller.isButtonEnabled),
                    ],
                  ),
                ),
              ),
              // "I'm already a member, Sign In" centered at the bottom
              Padding(
                padding: EdgeInsets.only(bottom: height * 0.03),
                child: GestureDetector(
                  onTap: () {

                    context.push(AppRoutes.signin_screen);

                  },
                  child: Text.rich(
                    TextSpan(
                      text: AppText.already_member,
                      style: TextStyle(color: Colors.black87, fontSize: width * 0.04),
                      children:  const [
                        TextSpan(
                          text: AppText.sign_in,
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
