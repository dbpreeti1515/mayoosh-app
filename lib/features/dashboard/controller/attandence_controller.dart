import 'package:get/get.dart';

class AttendanceController extends GetxController {

  // List of attendance data managed by GetX
  final RxList<Map<String, dynamic>> attendanceData = [
    {
      'name': 'Anjali S.',
      'jobTitle': 'Maid',
      'salary': '800',
      'present': 12,
      'absent': 2,
      'avatar': 'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=250',
    },
    {
      'name': 'Karan',
      'jobTitle': 'Cook',
      'salary': '1200',
      'present': 13,
      'absent': 1,
      'avatar': 'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=250',
    },
    {
      'name': 'Anita',
      'jobTitle': 'Nanny',
      'salary': '1000',
      'present': 14,
      'absent': 0,
      'avatar': 'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=250',
    },
  ].obs;

  // Function to add new attendance data
  void addAttendance(Map<String, dynamic> newEntry) {
    attendanceData.add(newEntry);
  }

  // Function to remove attendance data by index
  void removeAttendance(int index) {
    attendanceData.removeAt(index);
  }
}
