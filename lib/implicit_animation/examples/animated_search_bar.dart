import 'package:flutter/material.dart';

class AnimatedSearchBar extends StatelessWidget {
  const AnimatedSearchBar({super.key, this.onTap,
    required this.isClicked});
final Function()? onTap;
final bool  isClicked;
  @override
  Widget build(BuildContext context) {
    return
     AnimatedContainer(duration: Duration(
       seconds: 2
     ),
     color: Colors.grey.shade200,
     width: isClicked==true?100:400,
     curve: Curves.easeInOut,

     child:  TextFormField(
       decoration: InputDecoration(
           prefixIcon: Icon(Icons.search),
         border: OutlineInputBorder()
       ),

       onTap:onTap,
     ),
     )
    ;
  }
}
