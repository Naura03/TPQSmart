import 'package:flutter/material.dart';

const Color kPrimaryGreen = Color(0xFF3A9B7A);
const Color kLightGreen = Color(0xFF63C9A2);
const Color kAccentYellow = Color(0xFFFDEB93);
const Color kCardBackground = Color(0xFFF7FDFB);
const Color kRedStatus = Color(0xFFE53935);

const kAppGradient = LinearGradient(
  colors: [kLightGreen, kPrimaryGreen],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);

const kHeadlineLarge = TextStyle(
  color: Colors.white,
  fontSize: 28,
  fontWeight: FontWeight.bold,
);

const kHeadlineMedium = TextStyle(
  fontSize: 24,
  fontWeight: FontWeight.bold,
);

const kBodyText = TextStyle(
  fontSize: 16,
  color: Colors.grey,
);
