import 'package:flutter/material.dart';

class ThemeChinder extends ChangeNotifier {
  ThemeChinder();

  String _seedColorKey = 'green';

  String get seedColorKey => _seedColorKey;

  void changeColor(String key) {
    _seedColorKey = key;
    notifyListeners();
  }
}
