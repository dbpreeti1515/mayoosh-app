import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'components/texts/my_poppins_text.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String heading;
  final double preferredHeight;
  final double verticalSpacing;

  const CustomAppBar({
    super.key,
    required this.heading,
    required this.preferredHeight,
    required this.verticalSpacing,
  });

  @override
  Size get preferredSize => Size.fromHeight(preferredHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Column(
        children: [
          SizedBox(height: verticalSpacing),
          MyPoppinText22(text: heading),
          SizedBox(height: verticalSpacing),
        ],
      ),
      centerTitle: true,
    );
  }
}
