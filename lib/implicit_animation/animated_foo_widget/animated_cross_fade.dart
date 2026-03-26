import 'package:flutter/material.dart';
//switch between two widget

//excludeBottomFocus يعني:
//
// هل تمنع الودجت المخفية (اللي تحت) من استقبال الـ focus أثناء الـ crossfade أم لا.
class AnimatedCrossFadeExample extends StatelessWidget {
  const AnimatedCrossFadeExample({super.key, required this.isFirst});
final bool isFirst;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 300,
color: Colors.redAccent,
child: AnimatedCrossFade(
     firstCurve: Curves.easeIn,
    secondCurve: Curves.easeOut,
    firstChild: Text("Mariam"),
    secondChild: FlutterLogo(),
    crossFadeState:isFirst? CrossFadeState.showFirst:CrossFadeState.showSecond,
    duration: Duration(seconds: 2),
reverseDuration: Duration(seconds: 2),
),
    );
  }
}
