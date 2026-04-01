import 'package:flutter/material.dart';

class DecorationBoxTransationExample extends StatefulWidget {
  const DecorationBoxTransationExample({super.key});

  @override
  State<DecorationBoxTransationExample> createState() => _DecorationBoxTransationExampleState();
}

class _DecorationBoxTransationExampleState extends State<DecorationBoxTransationExample> with SingleTickerProviderStateMixin{
  late Animation<Decoration> animation;
  late AnimationController controller;
  @override
  void initState() {
    controller=AnimationController(vsync: this,duration: Duration(
      seconds: 2
    ),);
    animation=DecorationTween(
      begin: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.red
      ),
      end: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: Colors.yellow
      ),
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut));
    super.initState();
  }
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 120.0,),
          DecoratedBoxTransition(decoration: animation, child: Container(
            width: 200.0,
            height:200.0,

            child: FlutterLogo(size: 125,),
          )),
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
