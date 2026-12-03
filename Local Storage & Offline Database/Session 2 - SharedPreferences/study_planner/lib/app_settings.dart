import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettings extends ChangeNotifier {
  bool _darkMode;
  bool _loggedIn;
  String _studentName;

  AppSettings({
    required bool darkMode,
    required bool loggedIn,
    required String studentName,
  })  : _darkMode = darkMode,
        _loggedIn = loggedIn,
        _studentName = studentName;

  bool get darkMode => _darkMode;
  bool get loggedIn => _loggedIn;
  String get studentName => _studentName;

  Future<void> toggleDarkMode(bool value) async {
    _darkMode = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('dark_mode', value);
  }

  Future<void> toggleLoggedIn() async {
    _loggedIn = !_loggedIn;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('logged_in', _loggedIn);
  }

  Future<void> setStudentName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isNotEmpty) {
      _studentName = trimmed;
      notifyListeners();
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('student_name', trimmed);
    }
  }

  Future<void> resetPreferences() async {
    _darkMode = false;
    _loggedIn = false;
    _studentName = 'Student';
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('dark_mode');
    await prefs.remove('logged_in');
    await prefs.remove('student_name');
  }
}
