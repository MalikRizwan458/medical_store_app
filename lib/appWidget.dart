import 'package:flutter/material.dart';

class AppWidget {
  static TextStyle headlinesStyle() {
    return TextStyle(
      color: Colors.black,
      fontSize: 30,
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle simpleTextStyle() {
    return TextStyle(color: Colors.black, fontSize: 18);
  }

  static TextStyle whiteTextfieldStyle(double size) {
    return TextStyle(
      color: Colors.black,
      fontSize: size,
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle boldTextStyle() {
    return TextStyle(
      color: Colors.black,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle PrintboldTextStyle() {
    return TextStyle(
      color: Colors.black38,
      fontSize: 24,
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle logoStyle() {
    return TextStyle(
      color: Colors.black,
      fontSize: 35,
      fontWeight: FontWeight.w600,
    );
  }
}
