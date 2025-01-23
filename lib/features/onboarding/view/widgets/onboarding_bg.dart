import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:morp_app/constants/app_images.dart';
import '../../../../constants/app_color.dart';
import '../../../../constants/app_svgs.dart';

class OnboardingBg extends StatelessWidget {
  const OnboardingBg({super.key});

  @override
  Widget build(BuildContext context) {
    return  Stack(
      children: [
        // Gradient background
        Container(
          decoration: BoxDecoration(
            color: AppColor.primaryColorLight,
          ),
        ),
        // Blurred PNG content
        Positioned(
          top: 20.0, // 20dp from the top
          left: 0,
          right: 0,
          child: Image.asset(
            AppImages.faded_cloud, // Path to your PNG image
            fit: BoxFit.contain,
            color: Colors.white, // Apply a white tint with opacity
          ),
        ),
    ],
    );

  }

}
