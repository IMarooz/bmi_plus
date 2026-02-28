import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.height,
    required this.weight,
    required this.isMale,
  });

  final int height;
  final int weight;
  final bool isMale;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isMale ? Colors.blue : Colors.red,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Column(
              children: [
                Text(
                  "Your BMI is ",
                  style: TextStyle(color: Colors.white, fontSize: 42),
                ),
                SizedBox(height: 40),
                Text(
                  calculateBMI(
                    height.toDouble(),
                    weight.toDouble(),
                  ).toStringAsFixed(2),
                  style: TextStyle(color: Colors.white, fontSize: 42),
                ),
                SizedBox(height: 20),
                Text(
                  getResult(calculateBMI(height.toDouble(), weight.toDouble())),
                  style: TextStyle(color: Colors.white, fontSize: 42),
                ),
                SizedBox(height: 80),
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_circle_left,
                    color: Colors.white,
                    size: 50,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

double calculateBMI(double height, double weight) {
  double heightInMeter = height / 100;
  return weight / (heightInMeter * heightInMeter);
}

String getResult(double bmi) {
  if (bmi < 18.5) {
    return "Underweight";
  } else if (bmi >= 18.5 && bmi < 25) {
    return "Normal";
  } else if (bmi >= 25 && bmi < 30) {
    return "Overweight";
  } else {
    return "Obese";
  }
}
