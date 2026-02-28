import 'package:flutter/cupertino.dart';

class AnimatedPaddingExample extends StatelessWidget {
  const AnimatedPaddingExample({super.key, required this.padding});
final double padding;
  @override
  Widget build(BuildContext context) {
    return AnimatedPadding(padding: EdgeInsetsDirectional.all(padding),
        duration: Duration(
          seconds: 3
        ),curve: Curves.bounceInOut,
    child: const FlutterLogo(),
    );
  }
}
