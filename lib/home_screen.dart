import 'package:animation_practise/implicit_animation/animated_foo_widget/animated_align.dart';
import 'package:animation_practise/implicit_animation/animated_foo_widget/animated_container.dart';
import 'package:animation_practise/implicit_animation/animated_foo_widget/animated_cross_fade.dart';
import 'package:animation_practise/implicit_animation/animated_foo_widget/animated_default_text_style.dart';
import 'package:animation_practise/implicit_animation/animated_foo_widget/animated_opacity.dart';
import 'package:animation_practise/implicit_animation/animated_foo_widget/animated_padding.dart';
import 'package:animation_practise/implicit_animation/animated_foo_widget/animated_physical_mode.dart';
import 'package:animation_practise/implicit_animation/animated_foo_widget/animated_positioned.dart';
import 'package:animation_practise/implicit_animation/animated_foo_widget/animated_scale.dart';
import 'package:animation_practise/implicit_animation/examples/animated_search_bar.dart';
import 'package:animation_practise/implicit_animation/examples/button_press_effect.dart';
import 'package:animation_practise/implicit_animation/examples/collapse_fa_question.dart';
import 'package:animation_practise/implicit_animation/examples/custom_button_loading.dart';
import 'package:animation_practise/implicit_animation/examples/dynamic_popus.dart';
import 'package:animation_practise/implicit_animation/examples/expanding_user_profile.dart';
import 'package:animation_practise/implicit_animation/examples/selected_item_example.dart';
import 'package:animation_practise/implicit_animation/tween_animation/animation_builder.dart';
import 'package:flutter/material.dart';

import 'implicit_animation/animated_foo_widget/animated_positional_directional.dart';
import 'implicit_animation/tween_animation/diffcult_tween.dart';
import 'implicit_animation/tween_animation/text_style_tween.dart';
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
  double scale=1;
  bool isLoading=false;
  bool isClicked=false;
  bool isOpened=false;
  bool isPressed=false;
  bool isFirst=false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
 Padding(padding: EdgeInsetsDirectional.symmetric(horizontal: 20.0),
 child:      Column(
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
     // AnimatedPaddingExample(padding: padding)
     //     AnimatedScaleExample(scale: scale)
     // CustomButtonLoading(isLoading: isLoading,onPressed: (){
     //   isLoading=!isLoading;
     //   setState(() {
     //
     //   });
     //
     // },),
     // AnimatedSearchBar(isClicked: isClicked
     // ,onTap: (){
     //   isClicked=!isClicked;
     //   setState(() {
     //
     //   });
     //   },
     // ),
     // ExpandingUserProfile(isOpened:isOpened ,),
     // DynamicPopus(isOpened: isOpened),
    //
    // GestureDetector(
    //   onTapDown: (_) {
    //     isPressed = true;
    //     setState(() {});
    //   },
    //   onTapUp: (_) {
    //     isPressed = false;
    //     setState(() {});
    //   },
    //   onTapCancel: () {
    //     isPressed = false;
    //     setState(() {});
    //   },
    //   child:  ButtonPressEffect(isPressed: isPressed),
    // ),
    //  AnimatedCrossFadeExample(isFirst: isFirst),
    //  AnimatedDefaultTextStyleExample(isClicked: isClicked),
    //  AnimatedPositionalDirectionalExample(isClicked: isClicked),
    //  TweenAnimationBuilderExample3()
    //  BuildContainerTween()
     TextStyleTween1(),
const SizedBox(height: 24.0,),
     ElevatedButton(onPressed: (){
       // if(top==50 && right==30){
       //   top=20;
       //   right=0;
       // }else{
       //   top=100 ; right=90;
       // }
       //    if(padding==70){
       //      padding=20;
       //    }else{
       //      padding=70;
       //    }
       //    if(scale==1){
       //      scale=5;
       //    }else{
       //      scale=1;
       //    }
       isClicked=!isClicked;
       setState(() {

       });
     }, child: Text("Change"))
   ],
 ),
 )
    );
  }
}


