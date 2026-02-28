import 'package:bmi_plus/constants/colors.dart';
import 'package:bmi_plus/screens/control_screen.dart';
import 'package:bmi_plus/widgets/gender_card_widget.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          GenderCardWidget(
            text: "Male",
            icon: Icons.male,
            color: kBlue,
            onTap: () {Navigator.push(context, MaterialPageRoute(builder: (context) => ControlScreen(isMale: true,)));},
          ),
          GenderCardWidget(
            text: "Female",
            icon: Icons.female,
            color: kRed,
            onTap: () {Navigator.push(context, MaterialPageRoute(builder: (context) => ControlScreen(isMale: false,)));},
          ),
        ],
      ),
    );
  }
}
