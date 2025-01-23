
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LocationScreen extends StatelessWidget {
  const LocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Location Selection"),
        automaticallyImplyLeading: false, // Remove the back button
      ),
      body: const Center(child: Text("Location Selection Page")),
    );
  }
}