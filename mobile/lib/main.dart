import 'package:flutter/material.dart';
import 'package:mobile/splash_screen.dart';
import 'package:mobile/core/constants.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TPQSmart',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: kPrimaryGreen,
        fontFamily: 'Poppins',
      ),
      home: const SplashScreen(),
    );
  }
}
