import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  static const String _themeKey = 'theme_key';

  String _nama = '';
  String get nama => _nama;

  static const String _namaKey = 'nama_key';

  ThemeProvider(){
    _loadTheme();
    _loadNama(); // TAMBAHAN
  }

  void _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_themeKey) ?? false;

    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void toggleTheme(bool isOn) async{
    _themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(_themeKey, isOn);
  }

  // ===== TAMBAHAN: baca nama yang tersimpan saat aplikasi dibuka =====
  void _loadNama() async {
    final prefs = await SharedPreferences.getInstance();
    _nama = prefs.getString(_namaKey) ?? '';
    notifyListeners();
  }

  // ===== TAMBAHAN: simpan nama ke SharedPreferences =====
  void simpanNama(String nama) async {
    _nama = nama;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_namaKey, nama);
  }
}