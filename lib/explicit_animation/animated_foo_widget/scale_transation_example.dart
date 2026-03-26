import 'package:flutter/material.dart';

class ScaleTransationExample extends StatefulWidget {
  const ScaleTransationExample({super.key});

  @override
  State<ScaleTransationExample> createState() => _ScaleTransationExampleState();
}

class _ScaleTransationExampleState extends State<ScaleTransationExample>
    with SingleTickerProviderStateMixin {
  late Animation<double> scaleAnimation;
  late AnimationController animationController;

  @override
  void initState() {
    animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
      lowerBound: 0,
      upperBound: 5,
    );
    scaleAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(animationController);

    super.initState();
  }

  void startAndStopAnimation() {
    print("startAndStopAnimation");
  }

  void startAndStopController() {
    print("startAndStopController");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ScaleTransition(scale: scaleAnimation, child: FlutterLogo(size: 300)),
          SizedBox(height: 24.0),
          Wrap(
            spacing: 22,
            children: [
              ElevatedButton(
                onPressed: () {
                  animationController.forward();
                },
                child: Text("start"),
              ),
              ElevatedButton(
                onPressed: () {
                  animationController.reset();
                },
                child: Text("reset"),
              ),
              ElevatedButton(
                onPressed: () {
                  animationController.repeat(
                    min: 1,max: 3,
                    count: 2,
                  );
                },
                child: Text("repeat"),
              ),
              ElevatedButton(
                onPressed: () {
                  animationController.reverse();
                },
                child: Text("reverse"),
              ),
              ElevatedButton(
                onPressed: () {
                  animationController.stop();
                },
                child: Text("stop"),
              ),
              ElevatedButton(
                onPressed: () {
                  animationController.addListener(startAndStopController);
                  scaleAnimation.addListener(startAndStopAnimation);
                },
                child: Text("Start Listener "),
              ),
              ElevatedButton(
                onPressed: () {
                  animationController.addListener(startAndStopController);
                  scaleAnimation.addListener(startAndStopAnimation);
                },
                child: Text("Stop Listener "),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
