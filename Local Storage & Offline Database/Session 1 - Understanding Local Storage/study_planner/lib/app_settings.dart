import 'package:flutter/material.dart';

class AppSettings extends ChangeNotifier {
  bool _darkMode = false;
  bool _loggedIn = false;

  bool get darkMode => _darkMode;
  bool get loggedIn => _loggedIn;

  void toggleDarkMode(bool value) {
    _darkMode = value;
    notifyListeners();
  }

  void toggleLoggedIn() {
    _loggedIn = !_loggedIn;
    notifyListeners();
  }
}
