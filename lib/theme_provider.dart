import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {

  ThemeMode _themeMode = ThemeMode.light;
  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  static const String _themeKey = 'theme_key';

  String _userName = '';
  String get userName => _userName;
  static const String _nameKey = 'name_key';

  ThemeProvider() {
    _loadTheme();      // Ambil data tema
    _loadUserName();   // Ambil data nama
  }

  void _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_themeKey) ?? false;
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners(); // Beritahu UI untuk update
  }

  void toggleTheme(bool isOn) async {
    _themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners(); // Beritahu UI untuk update

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, isOn);
  }

  void _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    _userName = prefs.getString(_nameKey) ?? ''; // Jika kosong, isi string kosong ''
    notifyListeners(); // Beritahu UI untuk update
  }

  void saveUserName(String name) async {
    _userName = name;
    notifyListeners(); // Beritahu UI untuk update

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, name);
  }
}