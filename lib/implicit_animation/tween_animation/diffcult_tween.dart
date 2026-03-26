import 'dart:ui';

import 'package:flutter/material.dart';

class CustomTweenModel{
  final double width;
  final double height;
  final Color color;
  CustomTweenModel({
    required this.width,
    required this.height,
    required this.color,

  });
 static CustomTweenModel lerp({
    required CustomTweenModel begin,
    required CustomTweenModel end,
    required double t,

  }){
return CustomTweenModel(width: lerpDouble(begin.width, begin.width, t)!
    , height: lerpDouble(begin.height, begin.height, t)!,
    color:  Color.lerp(begin.color, begin.color, t)!,);
  }
}
class CustomTween extends Tween<CustomTweenModel>{
  CustomTween({required super.begin,required super.end});
@override
  CustomTweenModel lerp(double t) {

    return CustomTweenModel.lerp(
      begin: begin!,
      end:begin!,
      t: t
    );
  }
}
class BuildContainerTween extends StatelessWidget {
  const BuildContainerTween({super.key});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<CustomTweenModel>(
      curve: Curves.easeInOut,
        tween: CustomTween(

      begin: CustomTweenModel(width: 100, height: 100, color: Colors.red),
      end:CustomTweenModel(width: 200, height: 200, color: Colors.purple),
    )
        , duration: Duration(seconds: 1), builder: (context,value,child){
      return Container(
        width: value.width,
        height: value.height,
        color: value.color,
        child: child,
      );
        },
        child: FlutterLogo());
  }
}

