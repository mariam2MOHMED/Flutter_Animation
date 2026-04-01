import 'package:flutter/material.dart';

class FadeTransationExample extends StatefulWidget {
  const FadeTransationExample({super.key});

  @override
  State<FadeTransationExample> createState() => _FadeTransationExampleState();
}

class _FadeTransationExampleState extends State<FadeTransationExample> with SingleTickerProviderStateMixin{
  late Animation<double>animation;
  late AnimationController controller;
  @override
  void initState() {
controller=AnimationController(vsync: this,duration: Duration(
  seconds: 3
));
    animation=Tween<double>(
      begin: 0,end: 1
    ).animate(controller);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 120.0,),
          FadeTransition(opacity: animation,child: FlutterLogo(
            size: 200.0,
            curve: Curves.easeInOut,
          ),),
          ElevatedButton(onPressed: (){controller.forward();}, child: Text("forward")),
          ElevatedButton(onPressed: (){controller.reset();}, child: Text("reset")),
          ElevatedButton(onPressed: (){controller.repeat();}, child: Text("repeat")),
          ElevatedButton(onPressed: (){controller.stop();}, child: Text("stop")),
          ElevatedButton(onPressed: (){controller.reverse();}, child: Text("reverse")),
          ElevatedButton(onPressed: (){controller.animateTo(0.4);}, child: Text("animate to")),
        ],
      ),
    );
  }
}
