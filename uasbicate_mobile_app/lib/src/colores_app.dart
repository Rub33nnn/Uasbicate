import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

//Aqui estan definidos todos los colores que usa la app, tanto para modo claro como para modo oscuro
class ColoresApp {
    //Colores por defecto [modo oscuro]
    var darkcolorAppBar = Color.fromARGB(255, 10, 17, 28);
    var darkcolorFondo = Color.fromARGB(255, 32, 41, 54);
    var darkbordeDestacado = Color.fromARGB(255, 133, 100, 13);
    var darkborde = Color.fromARGB(255, 68, 68, 68);
    var darkcolorElemento = Color.fromARGB(255, 30, 41, 57);
    var darkcolorTextoPrincipal = Colors.white; 
    var darkcolorTextoSecundario = Color.fromARGB(255, 96, 103, 129);
  
  
    var lightcolorAppBar = Color.fromARGB(255, 0, 38, 99);
    var lightcolorFondo = Colors.white;
    var lightbordeDestacado = Color.fromARGB(255, 217, 182, 15);
    var lightborde = Color.fromARGB(255, 68, 68, 68);
    var lightcolorElemento = Colors.white;
    var lightcolorTextoPrincipal = Colors.black; 
    var lightcolorTextoSecundario = Color.fromARGB(255, 55, 59, 73);
}