import 'package:flutter/material.dart';

class AnimatedDefaultTextStyleExample extends StatelessWidget {
  const AnimatedDefaultTextStyleExample({super.key, required this.isClicked});
final bool isClicked;
  @override
  Widget build(BuildContext context) {
    return AnimatedDefaultTextStyle(
        curve: Curves.easeInOut,
        style: isClicked?TextStyle(
      color: Colors.deepOrange,fontSize: 20,fontWeight: FontWeight.bold
    ):TextStyle(
        color: Colors.deepPurple,fontSize: 25,fontWeight: FontWeight.bold
    ),
        duration: Duration(
          seconds: 1
        ), child: Text("Marian"));
  }
}
