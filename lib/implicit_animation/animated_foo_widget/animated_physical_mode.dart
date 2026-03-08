import 'package:flutter/material.dart';

class AnimatedPhysicalModeExample extends StatelessWidget {
  const AnimatedPhysicalModeExample({super.key, required this.isClicked});
final bool isClicked;
  @override
  Widget build(BuildContext context) {
    return AnimatedPhysicalModel(color:isClicked? Colors.red:Colors.blue,
        shadowColor: Colors.orange,
        elevation: isClicked?40:0,
        animateShadowColor: false,
        animateColor: true,
        duration: Duration(
          seconds: 2
        ), child: Text("data"));
  }
}
