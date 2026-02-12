import 'package:flutter/material.dart';
import 'package:notes_app/widgets/appbar.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  final List<String>favouriteList=[];
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
     appBar: AppbarWidget(title: "Favourites"),
     body: Column(
      children: [
        ListView.builder(itemCount:favouriteList.length,itemBuilder: (context,index){
          return ListTile(
               title: Text(favouriteList[index]),
          );
        })
      ],
     ),
    );
  }
}