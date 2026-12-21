import 'package:flutter/material.dart';

class SizeConfig {
  static const double mobile = 800;
  static const double tablet = 1200 ;
  static late double screenWidth, screenHeight;
  static init(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width;
    screenHeight = MediaQuery.of(context).size.height;
  }
}