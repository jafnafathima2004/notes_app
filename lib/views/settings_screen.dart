import 'package:flutter/material.dart';
import 'package:notes_app/theme/colors.dart';
import 'package:notes_app/widgets/appbar.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppbarWidget(title: "Settings",actions: [Icon(Icons.settings,color:Appcolors.whiteclr)],),
      body: Column(
      children: [
        Row(
          children: [
            CircleAvatar(child: Icon(Icons.person),),
            SizedBox(width: 5,),
            Text("name"),
          ],
        ),
        ListTile(
          
          title: Text("Account"),
        ),
        Divider(),
       ListTile(title: Text("Logout"),)
      ],
      ),
    );
  }
}