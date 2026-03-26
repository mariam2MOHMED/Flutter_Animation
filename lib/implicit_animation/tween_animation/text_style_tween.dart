import 'package:flutter/material.dart';

class TextStyleTween1 extends StatelessWidget {
  const TextStyleTween1({super.key});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(tween: TextStyleTween(
      begin: TextStyle(
        color: Colors.red,fontSize: 24.0,fontWeight: FontWeight.w400
      ),
      end:  TextStyle(
          color: Colors.purple,fontSize: 34.0,fontWeight: FontWeight.bold
      ),
    )
    , duration: Duration(
      seconds: 3
    ), builder: (context,value,child){
      return Text("Mariam",style: value,);
        });
  }
}
