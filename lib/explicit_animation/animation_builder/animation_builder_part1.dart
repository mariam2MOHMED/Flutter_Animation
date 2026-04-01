import 'package:flutter/material.dart';

class AnimationBuilderPart1 extends StatefulWidget {
  const AnimationBuilderPart1({super.key});

  @override
  State<AnimationBuilderPart1> createState() => _AnimationBuilderPart1State();
}

class _AnimationBuilderPart1State extends State<AnimationBuilderPart1> with SingleTickerProviderStateMixin{
  late Animation<Color?>animation;
  late AnimationController controller;
  @override
  void initState() {
controller=AnimationController(vsync: this,duration: Duration(seconds: 3));
animation=ColorTween(
  begin: Colors.red,end: Colors.green
).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut));
    super.initState(

    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 100.0,),
          AnimatedBuilder(
              animation: animation, builder: (context,child){
            return Container(
              color: animation.value,
              height: 200.0,
              width: 200.0,
              child:child ,//او فى حاجة بتبنى اكتر من مرة 
            );
          },
              child: Text("mariam")),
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
