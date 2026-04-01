import 'package:flutter/material.dart';

class PositionTransationExample extends StatefulWidget {
  const PositionTransationExample({super.key});

  @override
  State<PositionTransationExample> createState() => _PositionTransationExampleState();
}

class _PositionTransationExampleState extends State<PositionTransationExample> with SingleTickerProviderStateMixin{
  late Animation<RelativeRect> animation;
  late AnimationController controller;
  @override
  void initState() {
    controller=AnimationController(vsync: this,duration: Duration(
        seconds: 2
    ));
    animation=RelativeRectTween(
      begin:RelativeRect.fromLTRB(200, 0, 0, 0) ,end: RelativeRect.fromLTRB(0, 0, 200, 0)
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
       Stack(
         children: [
           Container(
             color: Colors.red,
             width:double.infinity,
           height: 200.0,
           ),
           PositionedTransition(rect: animation, child: FlutterLogo()),
         ],
       ),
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

class PositionTransationExample2 extends StatefulWidget {
  const PositionTransationExample2({super.key});

  @override
  State<PositionTransationExample2> createState() => _PositionTransationExample2State();
}

class _PositionTransationExample2State extends State<PositionTransationExample2>with SingleTickerProviderStateMixin {
  late Animation<RelativeRect> animation;
  late AnimationController controller;
  @override
  void initState() {
    controller=AnimationController(vsync: this,duration: Duration(
        seconds: 2
    ));
    animation=RelativeRectTween(
        begin:RelativeRect.fromDirectional(textDirection: TextDirection.rtl,
            start: 200, top: 0, end: 0, bottom: 0) ,
        end: RelativeRect.fromDirectional(textDirection: TextDirection.ltr,
            start: 200, top: 0, end: 0, bottom: 0)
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
          Stack(
            children: [
              Container(
                color: Colors.red,
                width:double.infinity,
                height: 200.0,
              ),
              PositionedTransition(rect: animation, child: FlutterLogo()),
            ],
          ),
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
class PositionTransationExample3 extends StatefulWidget {
  const PositionTransationExample3({super.key});

  @override
  State<PositionTransationExample3> createState() => _PositionTransationExample3State();
}

class _PositionTransationExample3State extends State<PositionTransationExample3>with SingleTickerProviderStateMixin{
  late Animation<RelativeRect> animation;
  late AnimationController controller;
  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    Rect rect = Rect.fromLTWH(0, 0, 100, 50);

    animation = RelativeRectTween(
      begin: RelativeRect.fromSize(rect, Size(200, 100)),
      end: RelativeRect.fromLTRB(0, 0, 200, 0),
    ).animate(controller);

    controller.forward(); // تشغيل الانيميشن
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(

        children: [
          SizedBox(height: 100.0,),
          Stack(
            children: [
              Container(
                color: Colors.red,
                width:double.infinity,
                height: 200.0,
              ),
              PositionedTransition(rect: animation, child: FlutterLogo()),
            ],
          ),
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
