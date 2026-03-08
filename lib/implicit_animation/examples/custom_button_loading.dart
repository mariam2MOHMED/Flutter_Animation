import 'package:flutter/material.dart';

class CustomButtonLoading extends StatelessWidget {
  const CustomButtonLoading({super.key, this.onPressed, required this.isLoading});
final void Function()? onPressed;
final bool isLoading;
  @override
  Widget build(BuildContext context) {
    return
   AnimatedContainer(
     width: isLoading==true?100:400,
     duration: Duration(seconds: 2),
   child:
   ElevatedButton(

       onPressed: onPressed,
       child:isLoading==true?CircularProgressIndicator()
           : Text("Login")),
   );
  }
}
