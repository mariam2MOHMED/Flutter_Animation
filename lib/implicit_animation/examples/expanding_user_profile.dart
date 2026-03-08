import 'package:flutter/material.dart';

class ExpandingUserProfile extends StatelessWidget {
  const ExpandingUserProfile({super.key, required this.isOpened});
 final bool isOpened;
  @override
  Widget build(BuildContext context) {
    return
     Column(
       children: [
    GestureDetector(
      onTap: (){


      },
      child:      AnimatedContainer(duration: Duration(seconds: 2),
        curve: Curves.easeInOut,
        child:   CircleAvatar(
          radius:isOpened? 30.0:50.0,
          backgroundImage: NetworkImage("https://wallpapers.com/images/hd/harry-potter-all-characters-lvbwsigjt3yykg3n.jpg"),

        ),
      ),
    ),
         SizedBox(height: 20.0,),
         if(isOpened)...[
           Text("Mariam Mohmed"),
           Text("Software Engineer"),
         ]
       ],
     )
    ;
  }
}
