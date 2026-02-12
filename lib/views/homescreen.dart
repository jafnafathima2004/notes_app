import 'package:flutter/material.dart';
import 'package:notes_app/theme/colors.dart';
import 'package:notes_app/views/addnotes_screen.dart';
import 'package:notes_app/widgets/appbar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
   final List<dynamic>notes =[];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppbarWidget(title: "My Notes",),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(itemCount: notes.length,itemBuilder: (context,index){
              return ListTile(title: notes[index],);
            },
                    
            ),
          ),
          Center(
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AddnotesScreen()),
                );
              },
              icon:  Icon(Icons.add_circle_outline,size: 50,color:Appcolors.blueclr,),
              
            ),
            
          ),
          SizedBox(height: 50,)
        ],
      ),
    );
  }
}
