import 'package:flutter/material.dart';

class TextProvider extends ChangeNotifier {
  String parentMessage = "";
  String childMessage = "";

  void setParentMessage(String msg) {
    parentMessage = msg;
    debugPrint(msg);
    notifyListeners();
  }

  void setChildMessage(String msg) {
    childMessage = msg;
    notifyListeners();
  }
}
