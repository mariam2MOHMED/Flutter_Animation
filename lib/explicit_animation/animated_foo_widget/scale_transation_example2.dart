import 'package:flutter/material.dart';
class ScaleTransationExample2 extends StatefulWidget {
  const ScaleTransationExample2({super.key});

  @override
  State<ScaleTransationExample2> createState() => _ScaleTransationExample2State();
}

class _ScaleTransationExample2State extends State<ScaleTransationExample2> with TickerProviderStateMixin{
 late Animation<double> redScale;
 late Animation<double> greenScale;
late AnimationController redController;
 late AnimationController greenController;
 void halfListener(){

   if(redController.value>=0.3){
     greenController.forward();
   }

 }

 void statusAnimation(AnimationStatus status){
print(status.isAnimating);
 }
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    redController=AnimationController(vsync: this,duration: Duration(
      seconds: 3
    ),

    );
    greenController=AnimationController(vsync: this,duration: Duration(
      seconds: 3
    ));
    redScale=Tween<double>(begin: 0,end: 1).animate(redController);
    greenScale=Tween<double>(begin: 0,end: 1).animate(greenController);

    redController.addListener(halfListener);
    redController.addStatusListener(statusAnimation);
}
@override
  void dispose() {
    // TODO: implement dispose
  redController.dispose();
  greenController.dispose();
    super.dispose();
  }

 @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ScaleTransition(scale: redScale,child: Container(
            height: 100.0,width: 100.0,
            color: Colors.red,
          ),),
          SizedBox(height: 10.0,),
          ScaleTransition(scale: greenScale,child: Container(
            height: 100.0,width: 100.0,
            color: Colors.green,
          ),),
          Wrap(
            spacing: 14,
            children: [
              ElevatedButton(onPressed: (){
                redController.forward();
              }, child: Text("play red")),
              ElevatedButton(onPressed: (){
                greenController.forward();
              }, child: Text("play  green")),
              ElevatedButton(onPressed: (){
                redController.reverse();
              }, child: Text("reverse red")),
              ElevatedButton(onPressed: (){
                greenController.reverse();
              }, child: Text("reverse     green")),
              ElevatedButton(onPressed: (){
                greenController.stop();
              }, child: Text("stop     green")),
              ElevatedButton(onPressed: (){
                redController.stop();
              }, child: Text("stop red")),

            ],
          ),
          ElevatedButton(onPressed: (){
            redController.forward();
          }, child: Text("play half")),
        ],
      ),
    );
  }
}
