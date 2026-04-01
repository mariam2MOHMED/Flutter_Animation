import 'package:flutter/material.dart';

class TweenAnimationBuilderExample extends StatelessWidget {
  const TweenAnimationBuilderExample({super.key});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<int>(tween: IntTween(
      begin: 50,end: 100,
    ), duration: Duration(
      seconds: 5
    ),
        builder: (context, value, widget) {
      return Text("$value ",style: TextStyle(
        color: Colors.black,
        fontSize: 24.0,
        fontWeight: FontWeight.bold

        ),);
    });
  }
}
class TweenAnimationBuilderExample1 extends StatelessWidget {
  const TweenAnimationBuilderExample1({super.key});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(tween: Tween<double>(
      begin: 50.0,end: 100.0,
    ), duration: Duration(
        seconds: 5
    ),
        builder: (context, value, widget) {
          return Container(
            width: value,
            height: value,
            color: Colors.yellow,
          );
        });
  }
}
class TweenAnimationBuilderColorExample extends StatelessWidget {
  const TweenAnimationBuilderColorExample({super.key});

  @override
  Widget build(BuildContext context) {
    return
      TweenAnimationBuilder<Color?>(
          tween: ColorTween(
        begin: Colors.red,end: Colors.yellow
      ), duration: Duration(
        seconds: 3
      ), builder: (context,value,child){
        return Container(
          color: value,
          width: 200.0,
          height: 200.0,
          child: child,
        );
      },
          child: Text("Mariam",style: TextStyle(
            color: Colors.white,fontWeight: FontWeight.bold,
            fontSize: 30.0
          ),));
  }
}
//build container tween
class TweenAnimationBuilderOpacityExample extends StatelessWidget {
  const TweenAnimationBuilderOpacityExample({super.key});

  @override
  Widget build(BuildContext context) {
    return
      TweenAnimationBuilder<double>(
          tween: Tween<double>(
              begin: 0.2,end: 1
          ), duration: Duration(
          seconds: 3
      ), builder: (context,value,child){
        return Opacity(opacity: value,child:  FlutterLogo(),);
      },
          child: Text("Mariam",style: TextStyle(
              color: Colors.white,fontWeight: FontWeight.bold,
              fontSize: 30.0
          ),));
  }
}
class AligmentTweenExample extends StatelessWidget {
  const AligmentTweenExample({super.key});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(tween: AlignmentTween(
      begin: Alignment.topCenter,
      end: Alignment.bottomLeft
    ), duration: Duration(
      seconds: 2
    ), builder: (context,value,child){
      return Align(
        alignment: value,
        child: FlutterLogo(
          size: 300.0,
        ),
      );
    });
  }
}
