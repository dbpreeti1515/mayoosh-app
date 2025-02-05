import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:morp_app/constants/app_sizer.dart';
import 'components/texts/my_poppins_text.dart';

// class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
//   final String heading;
//   final double preferredHeight;
//   // final double verticalSpacing;
//
//   const CustomAppBar({
//     super.key,
//     required this.heading,
//     required this.preferredHeight,
//     // required this.verticalSpacing,
//   });
//
//   @override
//   Size get preferredSize => Size.fromHeight(preferredHeight);
//
//   @override
//   Widget build(BuildContext context) {
//     return AppBar(
//       title: Container(
//         height: preferredHeight,
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               SizedBox(height: preferredHeight/3),
//               MyPoppinText22(text: heading),
//               // SizedBox(height: verticalSpacing),
//             ],
//           ),
//         ),
//       ),
//       centerTitle: true,
//       leading:  Icon(Icons.arrow_back_ios),
//     );
//   }
//
// }


import 'package:flutter/material.dart';


class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final Color titleColor;
  final VoidCallback? onBack;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.titleColor = Colors.black,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      automaticallyImplyLeading: false, // Prevents default back button
      leading: showBackButton
          ? IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
        onPressed: onBack ?? () => Navigator.of(context).pop(),
      )
          : null,
      title: MyPoppinText22(
        text: title,
        color: titleColor,
        height: height * 0.02,
        fontSize: AppSizer.fontSize20,
        fontWeight: FontWeight.w600,
      ),


    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}