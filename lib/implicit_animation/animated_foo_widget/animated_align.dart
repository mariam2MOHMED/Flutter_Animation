import 'package:flutter/cupertino.dart';

class AnimatedAlignExample extends StatelessWidget {
  const AnimatedAlignExample({super.key, required this.alignment});
  final AlignmentGeometry alignment;
  @override
  Widget build(BuildContext context) {
    return AnimatedAlign(alignment: alignment,
      curve: Curves.bounceInOut,
      duration: Duration(
      seconds: 2
    ),child: Text("Mariam "),);
  }
}
