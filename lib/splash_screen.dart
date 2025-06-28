import 'package:flutter/material.dart';
import 'dart:async'; // For Timer
import 'main.dart';
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Simulate a delay to show the splash screen for 3 seconds
    Timer(Duration(seconds: 3), () {
      // Navigate to the SyllabusTracker page after the splash screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SyllabusTracker()), // Navigate to your main screen
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset('assets/startup_image.jpeg'), // Your startup image
      ),
    );
  }
}
