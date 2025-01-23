// import 'dart:ui';
//
// import 'package:flutter/material.dart';
// import 'package:morp_app/constants/app_color/app_color.dart';
// import 'package:morp_app/constants/images/app_images.dart';
// import 'package:morp_app/constants/texts/my_primary_text.dart';
// import 'package:morp_app/features/onboarding/onboarding/view/widgets/onboarding_bg.dart';
// import 'package:flutter_svg/flutter_svg.dart';
//
// import '../../../../../constants/svgs/app_svgs.dart';
// class OnboardingScreen extends StatelessWidget {
//   const OnboardingScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//     return  Scaffold(
//       body: Stack(
//         children: [
//           // Gradient background
//          const OnboardingBg() ,
//           Positioned(
//               top: width*0.3, // 20dp from the top
//               left: 0,
//               right: 0,
//               child: Column(
//                 children: [
//                   Image.asset(AppImages.vector_welcome, height: height * 0.4,),
//                   SizedBox(height: width*0.05,),
//
//                   Padding(
//                     padding: EdgeInsets.symmetric(horizontal: width*0.031),
//                     child: Column(
//                       children: [
//                         MyPrimaryText(text: "Welcome to Morp", fontSize: width*0.060, fontWeight: FontWeight.bold, color: AppColor.white,),
//                         SizedBox(height: width*0.05,),
//                         MyPrimaryText(text: "Connecting you with trusted professionals for all your needs.", fontSize: width*0.036, color: AppColor.white,),
//                       ],
//                     ),
//                   ),
//
//                 ],
//               )),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:morp_app/constants/app_color.dart';
import 'package:morp_app/constants/app_images.dart';
import '../../../../constants/app_sizer.dart';
import '../../../../constants/route_constant.dart';
import '../../../authentication/view/screens/signup_screen.dart';
import '../widgets/onboarding_bg.dart';


class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _onboardingData = [
    {
      "image": AppImages.vector_welcome,
      "title": "Welcome to Morph",
      "subtitle": "Connecting you with trusted professionals for all your needs."
    },
    {
      "image": AppImages.vector_book,
      "title": "Book Services with Ease",
      "subtitle": "Select your service, choose a provider, and book instantly.Reliable help is just a few taps away."
    },
    {
      "image": AppImages.vector_track,
      "title": "Track your Requests",
      "subtitle": "Monitor ongoing tasks,rate completed jobs, and manage your bookings seamlessly"
    }
    // },
    // {
    //   "image": "assets/images/img3.jpg",
    //   "title": "Get Started Now",
    //   "subtitle": "Take your business to the next level with Morph."
    // },
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(

      body: Column(
        children: [
          Expanded(
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                const OnboardingBg(),
                PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemCount: _onboardingData.length,
                  itemBuilder: (context, index) {
                    return OnboardingPage(
                      image: _onboardingData[index]["image"]!,
                      title: _onboardingData[index]["title"]!,
                      subtitle: _onboardingData[index]["subtitle"]!,
                    );
                  },
                ),
                Positioned(
                  bottom: width*0.11,
                  left: width*0.041,
                  right: width*0.041,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {
                          _pageController.jumpToPage(_onboardingData.length - 1);
                        },
                        child: Text(
                          "Skip",
                          style: TextStyle(
                            color: _currentPage != _onboardingData.length - 1 ? Colors.white : Colors.transparent,
                            fontSize: AppSizer.fontSize16,
                          ),
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _onboardingData.length,
                              (index) => buildDot(index, context),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (_currentPage == _onboardingData.length - 1) {
                           context.push(AppRoutes.signup_screen);
                          } else {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                        child: CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: width*0.055,
                          child: Icon(Icons.arrow_forward_ios , color: AppColor.primaryColorLight, size: width*0.051,),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Container buildDot(int index, BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      height: 8,
      width: _currentPage == index ? 24 : 8,
      decoration: BoxDecoration(
        color: _currentPage == index ? Colors.white : Colors.white54,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
class OnboardingPage extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;

  const OnboardingPage({super.key,
    required this.image,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
         SizedBox(height: AppSizer.height*0.15), // Adjust this value to move the image up or down
        Image.asset(
          image,
          height: AppSizer.height*0.41,
        ),
         SizedBox(height: AppSizer.height*0.05),
        Text(
          title,
          style:  TextStyle(
            fontSize: AppSizer.fontSize24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          textAlign: TextAlign.center,
        ),
         SizedBox(height: AppSizer.height*0.02),
        Padding(
          padding:  EdgeInsets.symmetric(horizontal : AppSizer.horizontal1),
          child: Text(
            subtitle,
            style:  TextStyle(
              fontSize: AppSizer.fontSize14,
              color: Colors.white70,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

