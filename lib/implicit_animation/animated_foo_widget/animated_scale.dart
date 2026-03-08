import 'package:flutter/cupertino.dart';

class AnimatedScaleExample extends StatelessWidget {
  const AnimatedScaleExample({super.key, required this.scale});
final double scale;
  @override
  Widget build(BuildContext context) {
    return AnimatedScale(scale: scale,
        duration: Duration(
          seconds: 2
        ),
    curve: Curves.easeInBack,
      child: FlutterLogo(),
    );
  }
}
