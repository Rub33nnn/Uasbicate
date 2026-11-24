//Lista para seleccionar la Unida Academica

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:uasbicate_mobile_app/src/colores_app.dart';
import 'package:uasbicate_mobile_app/src/drawer_component.dart';
import 'package:uasbicate_mobile_app/src/splash_screen.dart';

import 'src/details_page.dart';

class Listview_UA extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'UbiUAS',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        shape: Border(
          bottom: BorderSide(
            color: tema.highlightColor,
            width: 2.0,
          ),
        ),
        centerTitle: true,
        backgroundColor: tema.appBarTheme.backgroundColor,
        elevation: 8,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: tema.scaffoldBackgroundColor
        ),
        child: FutureBuilder(
          future: DefaultAssetBundle.of(context).loadString('lib/assets/unidades_prueba.json'),
          initialData: [],
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            var showData = json.decode(snapshot.data.toString());
            return ListView.separated(
              itemCount: showData.length,
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox(height: 10,);
              },
              itemBuilder: (BuildContext context, int index) {
                return Container(
                  width: 40,
                  decoration: BoxDecoration(
                    color: tema.cardColor,
                    border: Border.all(color: Color.fromARGB(255, 68, 68, 68)),
                    borderRadius: BorderRadius.circular(10)
                  ),
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    minVerticalPadding: 5,
                    minTileHeight: 5,
                    leading: Image.network( //Esto va a cambiar a imagen de la web cuando hagamos el web service
                      '${showData[index]['imagen']}',
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                    title: Text(
                      '${showData[index]["nombre"]}',
                      style: TextStyle(
                        color: tema.primaryColor
                      ),
                    ),
                    subtitle: Text(
                      '${showData[index]["ubicacion"]}',
                      style: TextStyle(
                        color: tema.hoverColor
                      ),
                    ),
                     onTap: (){
                      Navigator.push(
                        context, 
                        PageRouteBuilder(
                          transitionDuration: Duration(milliseconds: 200),
                          reverseTransitionDuration: Duration(microseconds: 200),
                          pageBuilder: (context, animation, secondaryAnimation) => SplashScreen(
                            datosName: showData[index]["nombre"],
                            datosUbicacion: showData[index]["ubicacion"],
                            datosCoords: showData[index]["coordenadas"],
                            datosImage: showData[index]['imagen'],
                            datosdescr: showData[index]['descripcion'],
                            datosDom: showData[index]['domicilio'],
                          ),
                          transitionsBuilder: (context, animation, secondaryAnimation, child) {
                            return FadeTransition(
                              opacity: animation,
                              child: child,
                            );
                          },
                          opaque: true,
                          barrierColor: tema.scaffoldBackgroundColor
                        )
                      );
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
      drawer: Drawer(
        backgroundColor: tema.scaffoldBackgroundColor,
        shape: const RoundedRectangleBorder(),
        child: DrawerComponent(),
      ),
    );
  }
}