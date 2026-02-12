import 'package:flutter/material.dart';
import 'package:notes_app/theme/colors.dart';
import 'package:notes_app/theme/textstyl.dart';
import 'package:notes_app/widgets/appbar.dart';

class AddnotesScreen extends StatefulWidget {
  const AddnotesScreen({super.key});

  @override
  State<AddnotesScreen> createState() => _AddnotesScreenState();
}

class _AddnotesScreenState extends State<AddnotesScreen> {

   TextEditingController titlecontroller =TextEditingController();
   TextEditingController contentcontroller =TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppbarWidget(title: "Add New Notes"),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          
          children: [
            SizedBox(height: 50,),
            TextFormField( 
              controller: titlecontroller,
              decoration: InputDecoration(
                hintText: "Write a title",
                border: OutlineInputBorder()
              ),
            ),
            SizedBox(height: 5,),
            
              TextFormField(
                controller: contentcontroller,
                decoration: InputDecoration(
                  hintText: "write a content",
                  hintMaxLines: null,
                 
                  border:OutlineInputBorder()
                ),
              ),
          
            SizedBox(height: 10,),
         Center(
           child: FloatingActionButton(onPressed: (){},
           backgroundColor:Appcolors.blueclr,
           child: Text("Save",style: ApptextStyle.small(fontColor: Appcolors.whiteclr)),
           ),
         )
          
          ],
        ),
      ),
    );
  }
}