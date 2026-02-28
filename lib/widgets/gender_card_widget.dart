import 'package:flutter/material.dart';

class GenderCardWidget extends StatelessWidget {
  const GenderCardWidget({
    super.key,
    required this.text,
    this.icon,
    this.onTap, this.color,
  });
  final String text;
  final IconData? icon;
  final void Function()? onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(color: color),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                  icon, 
                  color: Colors.white,
                  size: 84,), 
                SizedBox(height: 16,),
                Text(text, style: TextStyle(color: Colors.white, fontSize: 28),)
                ],
          ),
        ),
      ),
    );
  }
}
