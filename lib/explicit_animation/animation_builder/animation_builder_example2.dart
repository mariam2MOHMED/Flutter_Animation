import 'package:flutter/material.dart';

class AnimationBuilderExample2 extends StatefulWidget {
  const AnimationBuilderExample2({super.key});

  @override
  State<AnimationBuilderExample2> createState() => _AnimationBuilderExample2State();
}

class _AnimationBuilderExample2State extends State<AnimationBuilderExample2> with SingleTickerProviderStateMixin{
 late Animation<double>animation;
 late AnimationController controller;
 @override
  void initState() {
controller=AnimationController(vsync: this,duration: Duration(seconds: 3),reverseDuration: Duration(
  seconds: 3
));
animation=Tween<double>(
  begin: 50.0,end: 0
).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 100.0,),
          AnimatedBuilder(animation: animation, builder: (context,child){
            return Container(
              width: 150.0,
              height: 150.0,
              decoration: BoxDecoration(
                color: Colors.deepOrange,
                borderRadius: BorderRadius.circular(animation.value)
              ),
            );
          }),
          ElevatedButton(onPressed: (){controller.forward();}, child: Text("forward")),
          ElevatedButton(onPressed: (){controller.reset();}, child: Text("reset")),
          ElevatedButton(onPressed: (){controller.repeat();}, child: Text("repeat")),
          ElevatedButton(onPressed: (){controller.stop();}, child: Text("stop")),
          ElevatedButton(onPressed: (){controller.reverse(
            
          );}, child: Text("reverse")),
          ElevatedButton(onPressed: (){controller.animateTo(0.4);}, child: Text("animate to")),
        ],
      ),
    );
  }
}
