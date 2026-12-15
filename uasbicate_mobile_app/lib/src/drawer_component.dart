import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uasbicate_mobile_app/src/colores_app.dart';
import 'package:uasbicate_mobile_app/src/theme_controller.dart';

class DrawerComponent extends StatelessWidget {
  final colores = ColoresApp();
  
  
  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Column(
      children: [
        Container(
          child: Padding(
            padding: EdgeInsetsGeometry.only(top: 50),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                
              Image.asset(
                "lib/assets/icon/ubiUasLogo.png",
                width: 100,
              ),
                SizedBox(height: 5,),
                Text(
                  "UbiUAS", 
                  style: TextStyle(
                    fontSize: 22,
                    color: tema.primaryColor
                  ),
                )
              ],
            ),
          ),
        ),
        SizedBox(height: 20,),
        Center(
          child: Row( 
            mainAxisAlignment: MainAxisAlignment.center,
            children: [ 
              FloatingActionButton(
                elevation: 0,
                backgroundColor: tema.appBarTheme.backgroundColor,
                child: Icon(Icons.light_mode, color: Colors.white,),
                onPressed: () {
                  ThemeController.cambiarTema(true);
                }
              ),
              SizedBox(width: 20,),
              FloatingActionButton(
                elevation: 0,
                backgroundColor: tema.appBarTheme.backgroundColor,
                child: Icon(Icons.dark_mode, color: Colors.white,),
                onPressed: () {
                  ThemeController.cambiarTema(false);
                }
              ),
              SizedBox(width: 20,),
              
            ],
          ),
        )
      ],
    );
  }
  void cambiarmodo(bool modoclaro) async{
    SharedPreferences modo = await SharedPreferences.getInstance();
    modo.setBool('lightmode', modoclaro);
  }
}