import 'package:bmi_plus/constants/colors.dart';
import 'package:bmi_plus/widgets/calculate_button_widget.dart';
import 'package:flutter/material.dart';

class ControlScreen extends StatefulWidget {
  const ControlScreen({super.key, required this.isMale});

  final bool isMale ;
  @override
  State<ControlScreen> createState() => _ControlScreenState();
}

class _ControlScreenState extends State<ControlScreen> {
  
  int weight = 40;
  int height = 150;
  @override
  Widget build(BuildContext context) {
    Color kMainColor = widget.isMale ? kBlue : kRed;
    return Scaffold(
      body: Stack(
        children: [
          Row(children: [
            Expanded(flex: 2,child: Container(
              child: Column(children: [
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(children: [
                      IconButton(icon: Icon(Icons.arrow_back_ios_new, size: 26,), color: kMainColor, onPressed: () {Navigator.pop(context);},),
                      Text("BMI", style: TextStyle(color: kMainColor, fontSize: 26))
                    ]),
                  ),
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(widget.isMale ? "Male":"Female", style: TextStyle(fontSize: 24),),
                      Icon(widget.isMale? Icons.male : Icons.female, color: kMainColor, size: 120,),
                      Text("Weight (KG)", style: TextStyle(fontSize: 24),),
                    ],
                  ),
                ),
                Expanded(child: ListView.builder(
                  physics: BouncingScrollPhysics(),
                  itemCount: 30,
                  itemBuilder: (context, index) {
                    int i = (index + 5) * 5;
                    return Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: GestureDetector(child: Center(child: Text("$i", style: TextStyle(fontSize: weight == i ? 42 : 24, color: weight == i ? kMainColor : Colors.black),)),
                      onTap: () {
                        setState(() {
                          weight = i;
                        });
                      },),
                    );
                  },
                )),
          
              ]),
            )),
          
            Expanded(flex: 1,child: Container(
              decoration: BoxDecoration(color: kMainColor),
              child: SafeArea(
                child: Column(children: [
                  SizedBox(height: 20),
                  Text("Height \n (CM)", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),),
                  SizedBox(height: 60),
          
                  
            Expanded(child: ListView.builder(
                  physics: BouncingScrollPhysics(),
                  itemCount: 26,
                  itemBuilder: (context, index) {
                    int i = (index + 25) * 5;
                    return Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: GestureDetector(child: Container(padding: EdgeInsets.all(12),decoration: 
                      BoxDecoration(color: height == i ? Colors.white : kMainColor, 
                        borderRadius: BorderRadius.circular(12)),
                      child: Center(child: Text("$i", style: TextStyle(fontSize: 24, color: height == i ? kMainColor : Colors.white),))),
                      onTap: () {
                        setState(() {
                          height = i;
                        });
                      },),
                    );
                  },
                )),
                ]),
              ),
            )),
          ]),
          CalculateButtonWidget(weight: weight, height: height,isMale:widget.isMale),
        ],
      ),
    );
  }
}