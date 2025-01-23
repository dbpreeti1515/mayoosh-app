import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GradientSvgIcon extends StatelessWidget {
  final String iconPath;
  final bool isSelected;
  final Gradient selectedGradient;

  const GradientSvgIcon({
    Key? key,
    required this.iconPath,
    required this.isSelected,
    required this.selectedGradient,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!isSelected) {
      return SvgPicture.asset(
        iconPath,
        width: 24,
        height: 24,
        color: Colors.grey,
      );
    }

    return ShaderMask(
      shaderCallback: (bounds) => selectedGradient.createShader(bounds),
      child: SvgPicture.asset(
        iconPath,
        width: 24,
        height: 24,
        color: Colors.white, // Gradient is applied here
      ),
    );
  }
}
