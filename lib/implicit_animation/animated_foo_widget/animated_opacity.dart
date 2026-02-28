import 'dart:developer';

import 'package:flutter/material.dart';

class AnimatedOpacityExample extends StatelessWidget {
  const AnimatedOpacityExample({super.key, required this.opacity});
final double opacity;
  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(opacity: opacity, duration: Duration(
      seconds: 2
    ),
    curve: Curves.easeInOutCirc,
    onEnd: (){
      log("Done");
    },
    child: Container(
      color: Colors.red,
      width: 200.0,
      height: 200.0,
    ),
    );
  }
}
