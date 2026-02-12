import 'package:flutter/material.dart';
import 'package:notes_app/theme/colors.dart';
import 'package:notes_app/theme/textstyl.dart';

class AppbarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;

  const AppbarWidget({super.key, required this.title, this.actions});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20),bottomRight: Radius.circular(20)),
      child: Container(
        height: kToolbarHeight+60,
        color: Appcolors.blueclr,
       child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.only(left: 30,top: 20),
          child: Text(title,style:ApptextStyle.small(),),
        )),
      ),
    );
  }
}
