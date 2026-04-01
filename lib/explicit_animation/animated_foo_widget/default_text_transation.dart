import 'package:flutter/material.dart';

class DefaultTextTransationExample extends StatefulWidget {
  const DefaultTextTransationExample({super.key});

  @override
  State<DefaultTextTransationExample> createState() => _DefaultTextTransationExampleState();
}

class _DefaultTextTransationExampleState extends State<DefaultTextTransationExample>with SingleTickerProviderStateMixin {
  late Animation<TextStyle> animation ;
  late AnimationController controller;
  @override
  void initState() {
controller=AnimationController(vsync: this,duration: Duration(
  seconds: 3
),);
animation=TextStyleTween(
  begin: TextStyle(
    fontSize: 25,color: Colors.red,
    fontWeight: FontWeight.w500
  ),
  end: TextStyle(
      fontSize: 50,fontWeight: FontWeight.bold,
    color: Colors.yellow
  )
).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut));
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 100.0,),
          DefaultTextStyleTransition(style: animation, child: Text("Mariam")),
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
