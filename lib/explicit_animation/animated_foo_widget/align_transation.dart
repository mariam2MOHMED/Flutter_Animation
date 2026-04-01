import 'package:flutter/material.dart';

class AlignTransationExample extends StatefulWidget {
  const AlignTransationExample({super.key});

  @override
  State<AlignTransationExample> createState() => _AlignTransationExampleState();
}

class _AlignTransationExampleState extends State<AlignTransationExample> with SingleTickerProviderStateMixin{
  late Animation<AlignmentGeometry> animation;
  late AnimationController controller;
  @override
  void initState() {
controller=AnimationController(vsync: this,duration: Duration(
  seconds: 2
));
animation=AlignmentTween(
  begin: Alignment.topLeft,end: Alignment.bottomRight
).animate(controller);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(

        children: [
          SizedBox(height: 100.0,),
          AlignTransition(alignment: animation, child: FlutterLogo(
            size: 250.0,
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

