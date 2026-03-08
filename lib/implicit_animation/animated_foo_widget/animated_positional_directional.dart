import 'package:flutter/material.dart';
//Like AnimatedPositional but control direction useful in switching language
class AnimatedPositionalDirectionalExample extends StatelessWidget {
  const AnimatedPositionalDirectionalExample({super.key, required this.isClicked});
  final bool isClicked;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
      Container(
      width: 200.0,
      height: 200.0,
      color: Colors.green,),
        AnimatedPositionedDirectional(
curve: Curves.easeInOut,

            start: isClicked?50:0,
            duration: Duration(
                seconds: 2
            ), child: Text("Mariam")),
      ],
    );


  }
}
