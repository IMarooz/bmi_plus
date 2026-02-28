import 'package:bmi_plus/constants/colors.dart';
import 'package:bmi_plus/screens/result_screen.dart';
import 'package:flutter/material.dart';

class CalculateButtonWidget extends StatelessWidget {
  const CalculateButtonWidget({super.key, required this.height, required this.weight, required this.isMale});
  final int height ;
  final int weight ;
  final bool isMale ;

  @override
  Widget build(BuildContext context) {
    return Positioned(bottom: MediaQuery.of(context).size.height * 0.02,left: MediaQuery.of(context).size.width * 2 /3 - 60,child: ElevatedButton(onPressed: () {
      Navigator.push(context, MaterialPageRoute(builder: (context) => ResultScreen(height: height, weight: weight, isMale: isMale,)));
    }, style: ElevatedButton.styleFrom(
            backgroundColor: kYellow,
            padding: EdgeInsets.symmetric(horizontal: 12,vertical: 10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
          ), child: Text("Calculate", style: TextStyle(fontSize: 16, color: Colors.white),)));
  }
}