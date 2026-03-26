import 'package:flutter/material.dart';

class AnimatedCat extends StatefulWidget {
  const AnimatedCat({super.key});

  @override
  State<AnimatedCat> createState() => _AnimatedCatState();
}

class _AnimatedCatState extends State<AnimatedCat> {
  int activeIndex=0;
  void selectIndex(int index){
    activeIndex=index;
    setState(() {

    });
  }
  double getWidth(){
    return MediaQuery.of(context).size.width*0.25;
  }
  @override
  Widget build(BuildContext context) {
    return       Scaffold(
      backgroundColor: Colors.black,
      body: Center(
          child:
          Container(

            width: MediaQuery.of(context).size.width*0.5,
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: Color(0xff292824),
                borderRadius: BorderRadius.circular(10)
            ),
            child: Stack(
              children: [
                AnimatedPositioned

                  (top: 0,
                    bottom: 0,
                    right: activeIndex==1?0:getWidth(),
                    left: activeIndex==0?0:getWidth(),
                    duration: Duration(
                        seconds: 2
                    ),
                    child: Container(
                      width: 50,
                      height: 30.0,
                      decoration: BoxDecoration(
                          color: Color(0xff5d5c63),
                          borderRadius: BorderRadius.circular(10)

                      ),
                    )),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(child:
                    InkWell(
                      onTap: ()=>selectIndex(0),
                      child:   Text("All",textAlign: TextAlign.center,style: TextStyle(
                          fontSize: 20.0,
                          color: Colors.white,
                          fontWeight: FontWeight.bold
                      ),),
                    )),
                    Expanded(child:
                 InkWell(
                   onTap: ()=>selectIndex(1),

                   child:
                   Text("Contacts",textAlign: TextAlign.center,
                     style: TextStyle(
                       fontSize: 20.0,
                       color: Colors.white,
                       fontWeight: FontWeight.bold
                   ),),
                 )
                    ),
                  ],
                ),
              ],
            ),
          )
      ),
    );
  }
}



class AnimatedCat1 extends StatefulWidget {
  const AnimatedCat1({super.key});

  @override
  State<AnimatedCat1> createState() => _AnimatedCat1State();
}

class _AnimatedCat1State extends State<AnimatedCat1> {
  int activeIndex = 0;

  void selectIndex(int index) {
    setState(() {
      activeIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.5,
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: const Color(0xff292824),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Stack(
            children: [

              AnimatedAlign(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                alignment: activeIndex == 0
                    ? Alignment.centerLeft
                    : Alignment.centerRight,
                child: FractionallySizedBox(
                  widthFactor: 0.5,
                  child: Container(
                    margin: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: const Color(0xff5d5c63),
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),


              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () => selectIndex(0),
                      child: Center(
                        child: Text(
                          "All",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () => selectIndex(1),
                      child: Center(
                        child: Text(
                          "Contacts",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}