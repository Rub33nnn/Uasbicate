//Lista para seleccionar la Unida Academica

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:uasbicate_mobile_app/src/drawer_component.dart';
import 'package:uasbicate_mobile_app/src/load_screen.dart';
import 'package:http/http.dart';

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
          bottom: BorderSide(color: tema.highlightColor, width: 2.0),
        ),
        centerTitle: true,
        backgroundColor: tema.appBarTheme.backgroundColor,
        elevation: 8,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(color: tema.scaffoldBackgroundColor),
        child: FutureBuilder(
          future: llamarUrl(),
          initialData: [],
          builder: (BuildContext context, AsyncSnapshot<List> snapshot) {
            
            if(snapshot.connectionState == ConnectionState.waiting){
              return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "lib/assets/icon/ubiUasLogo.png",
                        width: 200,
                        fit: BoxFit.cover,
                        alignment: const Alignment(0, 0),
                      ),
                      Text("Cargando...")
                    ],
                  ),
              );
            }
            
            if (snapshot.hasError){
              print("Datos con error: " + snapshot.data.toString());
              return Center(
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "lib/assets/icon/ubiUasLogo.png",
                        width: 200,
                        fit: BoxFit.cover,
                        alignment: const Alignment(0, 0),
                      ),
                      Text("Error al cargar los datos: ${snapshot.error}" ),
                    ],
                  ),
              );
            }

            if(!snapshot.hasData || snapshot.data!.isEmpty){
              return Center(
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "lib/assets/icon/ubiUasLogo.png",
                        width: 200,
                        fit: BoxFit.cover,
                        alignment: const Alignment(0, 0),
                      ),
                      Text("No hay datos disponibles para tu busqueda" ),
                    ],
                  ),
              );
            }

            var showData = snapshot.data!;

            return ListView.separated(
              itemCount: showData.length,
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox(height: 10);
              },
              itemBuilder: (BuildContext context, int index) {
                print("Datos: " + showData.toString());

                return Container(
                  width: 40,
                  decoration: BoxDecoration(
                    color: tema.cardColor,
                    border: Border.all(color: tema.dividerColor),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    minVerticalPadding: 5,
                    minTileHeight: 5,
                    leading: Image.network(
                      //Esto va a cambiar a imagen de la web cuando hagamos el web service
                      '${showData[index]['imagen_url']}',
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.school,
                          size: 60,
                        );
                      },
                    ),
                    title: Text(
                      '${showData[index]["nombre"]}',
                      style: TextStyle(color: tema.primaryColor),
                    ),
                    subtitle: Text(
                      '${showData[index]["ubicacion"]}',
                      style: TextStyle(color: tema.hoverColor),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          transitionDuration: Duration(milliseconds: 200),
                          reverseTransitionDuration: Duration(
                            microseconds: 200,
                          ),
                          pageBuilder:
                              (context, animation, secondaryAnimation) =>
                                  LoadScreen(
                                    id: showData[index]["id"],
                                    datosName: showData[index]["nombre"],
                                    datosUbicacion: showData[index]["ubicacion"],
                                    datosCoords: (showData[index]["ubicacion_fisica"]["punto"]["coordinates"][1].toString()) + ', ' + ((showData[index]["ubicacion_fisica"]["punto"]["coordinates"][0].toString())),
                                    datosImage: showData[index]['imagen_url'],
                                    datosdescr: showData[index]['descripcion'],
                                    datosDom: showData[index]['domicilio'],
                                  ),
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
                                return FadeTransition(
                                  opacity: animation,
                                  child: child,
                                );
                              },
                          opaque: true,
                          barrierColor: tema.scaffoldBackgroundColor,
                        ),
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

  Future<List> llamarUrl() async {
    var url = "https://uasbicate-back.onrender.com/api/v1/unidades-regionales";
    final respuesta = await get(Uri.parse(url));
    final _respuestajson = json.decode(respuesta.body);
    print(_respuestajson['data'][0]);
   
    return _respuestajson['data'];
  }
}
