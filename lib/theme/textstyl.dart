import 'package:flutter/material.dart';
import 'package:notes_app/theme/colors.dart';

class ApptextStyle{
    static TextStyle small(
        {Color?fontColor,
        double?fontSize,
        FontWeight?fontWeight}
    ){
        return TextStyle(
            color: fontColor??Appcolors.blackclr,
            fontSize:fontSize??20,
            fontWeight: fontWeight??FontWeight.w400,
        );
    }
    static TextStyle medium(
       { Color?fontColor,
        double?fontSize,
        FontWeight?fontWeight}
    ){
         return TextStyle(
            color: fontColor??Appcolors.blackclr,
            fontSize:fontSize??24,
            fontWeight: fontWeight??FontWeight.w600,
        );
    }
    static TextStyle large(
          { Color?fontColor,
        double?fontSize,
        FontWeight?fontWeight}
    ){
          return TextStyle(
            color: fontColor??Appcolors.blackclr,
            fontSize:fontSize??26,
            fontWeight: fontWeight??FontWeight.w800,
        );
    }
}