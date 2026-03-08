import 'package:flutter/material.dart';
class DynamicPopus extends StatelessWidget {
  const DynamicPopus({super.key, required this.isOpened});
final bool isOpened;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.network("https://wallpapers.com/images/hd/harry-potter-all-characters-lvbwsigjt3yykg3n.jpg",
        width: 150.0,
          height: 150.0,
         fit: BoxFit.cover,
        ),
AnimatedPositioned(
    top: isOpened?200:0,
    duration: Duration(
  seconds: 2
), child: Container(
  width: 150.0,
  height: 150.0,
  color: Colors.grey.shade300,
))
      ],
    );
  }
}
