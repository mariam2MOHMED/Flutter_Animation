import 'package:flutter/material.dart';

class AnimatedPositionedExample extends StatelessWidget {
  const AnimatedPositionedExample({super.key, required this.top, required this.right});
final double top;
  final double right;
  @override
  Widget build(BuildContext context) {
    return
      Stack(
        children: [
          Container(
            width: 200,
            height: 300,
            color: Colors.green,
          ),
          AnimatedPositioned(
            top: top,
            right:right , duration: Duration(
              seconds: 2
          ),
            curve: Curves.bounceOut,
            child: const FlutterLogo(), )
        ],
      );

  }
}
