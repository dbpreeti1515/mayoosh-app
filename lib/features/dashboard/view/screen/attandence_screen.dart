import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:morp_app/features/dashboard/controller/attandence_controller.dart';
import 'package:morp_app/features/dashboard/view/screen/attandence_detail_screen.dart';
import 'package:morp_app/features/dashboard/view/screen/widget/attandence_card.dart';
import 'package:morp_app/utils/custom_app_bar.dart';

class AttendanceScreen extends StatelessWidget {
  AttendanceScreen({super.key});

  final AttendanceController controller = Get.put(AttendanceController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: const CustomAppBar(title: "Attendance", showBackButton: false, ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(
              () => ListView.builder(
            itemCount: controller.attendanceData.length,
            itemBuilder: (context, index) {
              final item = controller.attendanceData[index];
              return AttendanceCard(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => AttendanceDetailScreen())),
                name: item['name'],
                jobTitle: item['jobTitle'],
                salary: item['salary'],
                present: item['present'],
                absent: item['absent'],
                avatarUrl: item['avatar'],
              );
            },
          ),
        ),
      ),
    );
  }
}
