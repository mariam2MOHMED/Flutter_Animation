import 'package:animation_practise/implicit_animation/animated_foo_widget/animated_align.dart';
import 'package:animation_practise/implicit_animation/animated_foo_widget/animated_container.dart';
import 'package:animation_practise/implicit_animation/animated_foo_widget/animated_opacity.dart';
import 'package:animation_practise/implicit_animation/animated_foo_widget/animated_padding.dart';
import 'package:animation_practise/implicit_animation/animated_foo_widget/animated_positioned.dart';
import 'package:flutter/material.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double width=200;
  double height=200;

  Color color=Colors.redAccent;
  double opacity=0.8;
  double top=50;
  double right=30;
  double padding=70;
  AlignmentGeometry alignment=AlignmentGeometry.center;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
       // crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 50.0,),
         //  AnimatedContainerExample(
         // width: width,
         //    height: height,
         //    color: color,
         //  ),
         //  AnimatedOpacityExample(opacity: opacity),
         //  AnimatedAlignExample(alignment: alignment),
         //
         //  AnimatedPositionedExample(top: top, right: right)
      AnimatedPaddingExample(padding: padding)
          ,
          const SizedBox(height: 24.0,),
          ElevatedButton(onPressed: (){
         // if(top==50 && right==30){
         //   top=20;
         //   right=0;
         // }else{
         //   top=100 ; right=90;
         // }
            if(padding==70){
              padding=20;
            }else{
              padding=70;
            }
            setState(() {

            });
          }, child: Text("Change"))
        ],
      ),
    );
  }
}


