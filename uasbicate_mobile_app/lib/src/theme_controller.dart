
//Controlador del tema de la app
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController {
  static final ValueNotifier<ThemeMode> themeMode = 
    ValueNotifier(ThemeMode.dark);

  static Future<void> cargarTema() async {
    final prefs = await SharedPreferences.getInstance();

    bool modoClaro = prefs.getBool('lightmode') ?? false;

    themeMode.value = modoClaro ? ThemeMode.light: ThemeMode.dark;
  }

  static Future <void> cambiarTema(bool modoClaro) async {
    themeMode.value = modoClaro ? ThemeMode.light: ThemeMode.dark;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('lightmode', modoClaro);
  }
}