import 'package:flutter/material.dart';

import 'explicit_animation/animated_foo_widget/scale_transation_example.dart';
import 'explicit_animation/animated_foo_widget/scale_transation_example2.dart';
import 'home_screen.dart';
import 'implicit_animation/animated_foo_widget/animated_switcher.dart';
import 'implicit_animation/examples/animated_cat.dart';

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
      home: const AnimatedSwitcherExample(),
    );
  }
}


