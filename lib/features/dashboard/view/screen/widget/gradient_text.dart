import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class GradientText extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Gradient selectedGradient;

  const GradientText({
    required this.label,
    required this.isSelected,
    required this.selectedGradient,
  }) ;

  @override
  Widget build(BuildContext context) {
    if (!isSelected) {
      return Text(
        label,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      );
    }

    return ShaderMask(
      shaderCallback: (bounds) => selectedGradient.createShader(bounds),
      child: Text(
        label,
        style: const TextStyle(fontSize: 12, color: Colors.white), // Apply gradient
      ),
    );
  }

}
