import 'package:flutter/material.dart';

class AnimatedSwitcherDemo extends StatefulWidget {
  const AnimatedSwitcherDemo({super.key});

  @override
  State<AnimatedSwitcherDemo> createState() => _AnimatedSwitcherDemoState();
}

class _AnimatedSwitcherDemoState extends State<AnimatedSwitcherDemo> {
  bool isLoading = false;
  bool isDone = false;

  void handleClick() async {
    setState(() {
      isLoading = true;
      isDone = false;
    });

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      isLoading = false;
      isDone = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: handleClick,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          ),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),


            transitionBuilder: (child, animation) {
              return ScaleTransition(
                scale: animation,
                child: FadeTransition(
                  opacity: animation,
                  child: child,
                ),
              );
            },

            child: isLoading
                ? const SizedBox(
              key: ValueKey("loading"),
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
                : isDone
                ? const Icon(
              Icons.check,
              key: ValueKey("done"),
              color: Colors.white,
            )
                : const Text(
              "Submit",
              key: ValueKey("text"),
            ),
          ),
        ),
      ),
    );
  }
}
class AnimatedSwitcherExample extends StatefulWidget {
  const AnimatedSwitcherExample({super.key});

  @override
  State<AnimatedSwitcherExample> createState() => _AnimatedSwitcherExampleState();
}

class _AnimatedSwitcherExampleState extends State<AnimatedSwitcherExample> {
  bool isLoading=false;
  bool isDone=false;
void handleClick()async{
  setState(() {
    isLoading=true;
     isDone=false;
  });
 await Future.delayed(Duration(seconds: 3));
  setState(() {
    isLoading=false;
    isDone=true;
  });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            style:ElevatedButton.styleFrom(
              backgroundColor: Colors.deepOrange,
              fixedSize: Size(MediaQuery.of(context).size.width, 50)
            ) ,
              onPressed:handleClick, child: AnimatedSwitcher(
            transitionBuilder: (child, animation) {
              return ScaleTransition(
                scale: animation,
                child: FadeTransition(
                  opacity: animation,
                  child: child,
                ),
              );
            },
            duration: Duration(seconds: 1),
          child: isLoading==true?
        Center(
          child:   CircularProgressIndicator(
            key: ValueKey("loading"),

            strokeWidth: 2,color: Colors.white,
            )
        )
              :isDone?Icon(

            Icons.check_box,   key: ValueKey("right"),size: 22.0,color: Colors.green,):
          Text("submit",   key: ValueKey("submit"),style: TextStyle(
            fontSize: 22.0,fontWeight: FontWeight.bold,color: Colors.white
          ),),
          ))
        ],
      ),
    );
  }
}
