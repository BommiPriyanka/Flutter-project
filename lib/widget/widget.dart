import 'package:flutter/material.dart';

//9
class AppWidget {
  //10
  static TextStyle boldTextFeildStyle() {
    //11
    return TextStyle(color: Colors.black, fontSize: 28.0, fontWeight: FontWeight.bold);
  }

  static TextStyle lightTextFeildStyle() {
    //15
    return TextStyle(color: Colors.black54, fontSize: 20.0, fontWeight: FontWeight.bold);
  }

  static TextStyle semiboldTextFeildStyle() {
    return TextStyle(color: Colors.black, fontSize: 20.0, fontWeight: FontWeight.bold);
  }
}
