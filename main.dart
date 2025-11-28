import 'package:flutter/material.dart';
import 'package:flutter_application_8/OnboardingScreen.dart';

void main() {
  runApp(KhmerCafeApp());
}

class KhmerCafeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ហាងកាហ្វេខ្មែរ',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        scaffoldBackgroundColor: Color(0xFFF5F5F5),
        fontFamily: 'Khmer OS',
      ),
      home: OnboardingScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
