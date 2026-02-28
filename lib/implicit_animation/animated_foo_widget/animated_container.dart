import 'dart:developer';

import 'package:flutter/cupertino.dart';

class AnimatedContainerExample extends StatelessWidget {
  const AnimatedContainerExample({super.key, required this.width, required this.height, required this.color});
final double width;final double height;final Color color;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(duration: Duration(

      seconds: 3
    ),
    onEnd: (){
log("done");
    },
      curve: Curves.easeInCubic,
      width: width,
      height: height,

      decoration: BoxDecoration(
     color: color,
        borderRadius: BorderRadius.circular(20.0)
      ),
    );
  }
}
