import 'package:flutter/material.dart';

import 'explicit_animation/animated_foo_widget/align_transation.dart';
import 'explicit_animation/animated_foo_widget/decoration_box_transation.dart';
import 'explicit_animation/animated_foo_widget/default_text_transation.dart';
import 'explicit_animation/animated_foo_widget/fade_transation.dart';
import 'explicit_animation/animated_foo_widget/position_transation.dart';
import 'explicit_animation/animated_foo_widget/rotation_transation.dart';
import 'explicit_animation/animated_foo_widget/scale_transation_example.dart';
import 'explicit_animation/animated_foo_widget/scale_transation_example2.dart';
import 'explicit_animation/animated_foo_widget/size_transation.dart';
import 'explicit_animation/animation_builder/animation_builder_example2.dart';
import 'explicit_animation/animation_builder/animation_builder_part1.dart';
import 'home_screen.dart';
import 'implicit_animation/animated_foo_widget/animated_list_view.dart';
import 'implicit_animation/animated_foo_widget/animated_switcher.dart';
import 'implicit_animation/examples/animated_cat.dart';
import 'implicit_animation/tween_animation/animation_builder.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
debugShowCheckedModeBanner: false,
      home:  AnimationBuilderExample2(),
    );
  }
}


