import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance"),
        automaticallyImplyLeading: false, // Remove the back button
      ),
      body: const Center(child: Text("Attendance Page")),
    );
  }
}