import 'package:flutter/material.dart';

class SelectedItemExample extends StatefulWidget {
const    SelectedItemExample({super.key,});

  @override
  State<SelectedItemExample> createState() => _SelectedItemExampleState();
}

class _SelectedItemExampleState extends State<SelectedItemExample> {
  List<String>cats=[
    "Mariam",
    "Mariam",
    "Mariam",
    "Mariam",
    "Mariam",
    "Mariam",
    "Mariam",
    "Mariam",
    "Mariam",
  ];
  int activeIndex=0;
  @override
  Widget build(BuildContext context) {
    return
     SizedBox(
       height: 50.0,
       child:  ListView.separated(
           scrollDirection: Axis.horizontal,
           itemBuilder: (context,index){
         return
           GestureDetector(
             onTap: (){
               activeIndex=index;
               setState(() {

               });
             },
             child:   AnimatedContainer(duration: Duration(seconds: 1),
               curve: Curves.easeInOut,
               padding: EdgeInsetsDirectional.symmetric(
                 horizontal: 6,
                 vertical: 7
               ),
               alignment: AlignmentDirectional.center,
               decoration:   BoxDecoration(
                   color: activeIndex==index?Colors.deepOrange:Colors.white,
                   borderRadius: BorderRadius.circular(24.0),
                   border: Border.all(
                       width: 1.5,
                       color: activeIndex==index?Colors.deepOrange:Colors.black
                   )
               ),
               child: Text("${cats[index]} $index",style: TextStyle(
                   color: activeIndex==index?Colors.white:Colors.black
               ),),
             ),
           );
       },
           separatorBuilder: (context,index){
             return SizedBox(width: 16.0,);
           }, itemCount: cats.length),
     );
  }
}

