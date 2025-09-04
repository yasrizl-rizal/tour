import 'package:flutter/material.dart';
import 'package:tour/core/themes/color_manager.dart';
import 'package:tour/core/themes/text_manager.dart';

class ThemeManager {
  static ThemeData get theme => ThemeData(
        primaryColor: ColorManager.greeColor,
        primaryColorLight: const Color(0xFFffffff),
        brightness: Brightness.light,
        fontFamily: 'Rubik',
        scaffoldBackgroundColor: Colors.grey[50],
        platform: TargetPlatform.iOS,
        appBarTheme: const AppBarTheme(
            backgroundColor: Colors.green,
            elevation: 0.0,
            centerTitle: false,
            titleTextStyle: TextStyle(
              color: Colors.white,
              fontSize: 18,
            ),
            iconTheme: IconThemeData(
              size: 30,
              color: Colors.white,
            )),
        iconTheme: const IconThemeData(
          size: 30,
        ),
        textTheme: TextManager.textStyle,
      );
}
