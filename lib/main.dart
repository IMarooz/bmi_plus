import 'package:bmi_plus/screens/home_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(BmiPlus());
}

class BmiPlus extends StatelessWidget {
  const BmiPlus({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}