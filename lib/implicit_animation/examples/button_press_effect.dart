import 'package:flutter/material.dart';

class ButtonPressEffect extends StatelessWidget {
  const ButtonPressEffect({super.key, required this.isPressed});
final bool isPressed;
  @override
  Widget build(BuildContext context) {
    return
    AnimatedScale(
        curve: Curves.easeInOut,
        filterQuality: FilterQuality.medium,
        scale: isPressed==true?1.5:1, duration: Duration(
          seconds: 2
      ),
        child: ElevatedButton(

            style:ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                foregroundColor: Colors.white
            ) ,
            onPressed: (){}, child: Text("Press")),
      )
    ;
  }
}
