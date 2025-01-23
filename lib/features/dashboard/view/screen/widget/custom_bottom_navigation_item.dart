import 'package:flutter/cupertino.dart';

// BottomNavigationBarItem _buildBottomNavigationItem(int index, String iconPath, String label, BuildContext context,int _currentIndex , Gradient _selectedGradient) {
//   bool isSelected = _currentIndex == index;
//
//   return BottomNavigationBarItem(
//     icon: Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         _buildGradientSvgIcon(iconPath, isSelected),
//         const SizedBox(height: 4),
//         _buildGradientText(label, isSelected),
//         const SizedBox(height: 4),
//         if (isSelected)
//           Container(
//             height: 2,
//             width: MediaQuery.of(context).size.width * 0.2,
//             decoration: BoxDecoration(
//               gradient: _selectedGradient,
//             ),
//           ),
//       ],
//     ),
//     label: "",
//   );
// }

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:morp_app/features/dashboard/view/screen/widget/gradient_text.dart';

import 'gradient_svg_icon.dart';

// class CustomBottomNavigationItem extends StatelessWidget {
//   final int index;
//   final String iconPath;
//   final String label;
//   final int currentIndex;
//   final Gradient selectedGradient;
//
//   const CustomBottomNavigationItem({
//     Key? key,
//     required this.index,
//     required this.iconPath,
//     required this.label,
//     required this.currentIndex,
//     required this.selectedGradient,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     bool isSelected = currentIndex == index;
//
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         _buildGradientSvgIcon(iconPath, isSelected),
//         const SizedBox(height: 4),
//         GradientText(label: label, isSelected: isSelected, selectedGradient: selectedGradient,),
//         const SizedBox(height: 4),
//         if (isSelected)
//           Container(
//             height: 2,
//             width: MediaQuery.of(context).size.width * 0.2,
//             decoration: BoxDecoration(
//               gradient: selectedGradient,
//             ),
//           ),
//       ],
//     );
//   }
//
//   Widget _buildGradientSvgIcon(String path, bool isSelected) {
//     // Replace with your actual SVG rendering logic
//     return isSelected
//         ? Text("Icon Selected") // Replace with your actual icon logic
//         : Text("Icon");
//   }
//
// }

BottomNavigationBarItem buildBottomNavigationItem(int index, String iconPath, String label, int _currentIndex , BuildContext context, Gradient _selectedGradient) {
  bool isSelected = _currentIndex == index;

  return BottomNavigationBarItem(
    icon: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GradientSvgIcon(iconPath : iconPath, isSelected : isSelected , selectedGradient : _selectedGradient),
        const SizedBox(height: 4),
        GradientText(label : label,isSelected : isSelected ,  selectedGradient : _selectedGradient),
        const SizedBox(height: 4),
        if (isSelected)
          Container(
            height: 2,
            width: MediaQuery.of(context).size.width * 0.2,
            decoration: BoxDecoration(
              gradient: _selectedGradient,
            ),
          ),
      ],
    ),
    label: "",
  );
}

