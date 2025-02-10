import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:morp_app/features/dashboard/view/screen/attandence_detail_screen.dart';
import 'package:morp_app/features/dashboard/view/screen/support_screen.dart';
import 'package:morp_app/features/dashboard/view/screen/widget/custom_bottom_navigation_item.dart';

import 'bookings_screen.dart';
import 'attandence_screen.dart';
import 'home_screen.dart';

class DashboardScreen extends StatefulWidget {
  final int initialIndex;

  // Accepting initialIndex to set the starting tab
  const DashboardScreen({super.key, this.initialIndex = 0});

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int? _currentIndex;

  final List<Widget> _screens = [
    HomeScreen(),
     BookingsScreen(),
    AttendanceScreen(),
    SupportScreen(),
  ];

  final Gradient _selectedGradient = const LinearGradient(
    colors: [
      Color(0xFFFF7043),
      Color(0xFFFFA726),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  @override
  void initState() {
    super.initState();
    // Set the current index to the passed initialIndex
    _currentIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _screens[_currentIndex!],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex!,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedFontSize: 0,
        unselectedFontSize: 0,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: [
          buildBottomNavigationItem(0, 'assets/svgs/home.svg', "Home" , _currentIndex! , context, _selectedGradient ),
          buildBottomNavigationItem(1, 'assets/svgs/bookings.svg', "Bookings", _currentIndex! , context, _selectedGradient ),
          buildBottomNavigationItem(2, 'assets/svgs/attendance.svg', "Attendance", _currentIndex! , context, _selectedGradient),
          buildBottomNavigationItem(3, 'assets/svgs/support.svg', "Support", _currentIndex! , context, _selectedGradient),
        ],
      ),
    );
  }

// BottomNavigationBarItem buildBottomNavigationItem(int index, String iconPath, String label,) {
//   bool isSelected = _currentIndex == index;
//
//   return BottomNavigationBarItem(
//     icon: Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         buildGradientSvgIcon(iconPath, isSelected),
//         const SizedBox(height: 4),
//         buildGradientText(label, isSelected),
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
//
// Widget buildGradientSvgIcon(String iconPath, bool isSelected) {
//   if (!isSelected) {
//     return SvgPicture.asset(
//       iconPath,
//       width: 24,
//       height: 24,
//       color: Colors.grey,
//     );
//   }
//
//   return ShaderMask(
//     shaderCallback: (bounds) => _selectedGradient.createShader(bounds),
//     child: SvgPicture.asset(
//       iconPath,
//       width: 24,
//       height: 24,
//       color: Colors.white, // Apply gradient
//     ),
//   );
// }
//
// Widget buildGradientText(String label, bool isSelected) {
//   if (!isSelected) {
//     return Text(
//       label,
//       style: const TextStyle(fontSize: 12, color: Colors.grey),
//     );
//   }
//
//   return ShaderMask(
//     shaderCallback: (bounds) => _selectedGradient.createShader(bounds),
//     child: Text(
//       label,
//       style: const TextStyle(fontSize: 12, color: Colors.white), // Apply gradient
//     ),
//   );
// }

}








