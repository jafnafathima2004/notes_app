import 'package:flutter/material.dart';
import 'package:notes_app/theme/colors.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    // setState(() {
    //   Future.delayed(Duration(seconds: 5));
    // Navigator.push(context, MaterialPageRoute(builder: (context)=>Loginscreen()));
    // });
    
    return  Scaffold(
      
      body: Center(
        child: Icon(Icons.note_alt_rounded,color:Appcolors.yellowclr,size: 100,),
        
      ),
      
    );
  }
}