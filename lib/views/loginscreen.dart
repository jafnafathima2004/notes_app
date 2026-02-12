import 'package:flutter/material.dart';
import 'package:notes_app/theme/colors.dart';
import 'package:notes_app/theme/textstyl.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
  
}

class _LoginscreenState extends State<Loginscreen> {
  TextEditingController emailcontroller=TextEditingController();
  TextEditingController passwordcontroller=TextEditingController();
  final formkey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Form(
        key: formkey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 100,),
                      Center(child: Icon(Icons.note_alt_rounded,size: 100,color:Appcolors.yellowclr)),
                      Center(child: Text("Welcome Back!",style:ApptextStyle.large(fontColor: Appcolors.blueclr))),
                    SizedBox(height: 50,),
                    TextFormField(
                      validator: (value) {
                      
                      },
                   controller: emailcontroller,
                    decoration:InputDecoration(
                      hintText: "Email address ",
                      prefixIcon: Icon(Icons.email),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))
                  
                    ),
                    ),
                    SizedBox(height: 4,),
                    TextFormField(
                      controller: passwordcontroller,
                      decoration: InputDecoration(
                        hintText: "Password",
                        prefixIcon: Icon(Icons.remove_red_eye),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))
                        
                      ),
                    ),
                    SizedBox(height: 50,),
                    Center(
                      child: ElevatedButton(onPressed: (){},
                      
                style:ElevatedButton.styleFrom(backgroundColor: Appcolors.blueclr),
                child: SizedBox(
                        width: 200,
                        child: Center(child: Text("Login",style: ApptextStyle.medium(fontColor: Appcolors.whiteclr)))),) ,
                      ),
                    
                    ],
            ),
          ),
        ),
      )
    );
    
  }
}