//Lista para seleccionar la Unida Academica

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uasbicate_mobile_app/src/colores_app.dart';
import 'package:uasbicate_mobile_app/src/drawer_component.dart';
import 'package:uasbicate_mobile_app/src/load_screen.dart';
import 'package:http/http.dart';
import 'package:uasbicate_mobile_app/src/theme_controller.dart';

class Listview_UA extends StatelessWidget {
  final colores = ColoresApp();
  bool modooscuro = true;
  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'UbiUAS',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          FloatingActionButton(
            elevation: 0,
            backgroundColor: Colors.transparent,
            child: Icon(
              Icons.brightness_medium,
              color: Colors.white
            ),
            onPressed: () {
              if(modooscuro){
                modooscuro = false;
                ThemeController.cambiarTema(false);
              }else{
                modooscuro = true;
                ThemeController.cambiarTema(true);
              }
              
            },
          ),
        ],
        shape: Border(
          bottom: BorderSide(color: tema.highlightColor, width: 2.0),
        ),
        centerTitle: true,
        backgroundColor: tema.appBarTheme.backgroundColor,
        elevation: 8,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 4, vertical: 10),
        decoration: BoxDecoration(color: tema.scaffoldBackgroundColor),
        child: FutureBuilder(
          future: llamarUrl(),
          initialData: [],
          builder: (BuildContext context, AsyncSnapshot<List> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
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
                    Text("Cargando..."),
                  ],
                ),
              );
            }

            if (snapshot.hasError) {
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
                    Text("Error al cargar los datos: ${snapshot.error}"),
                  ],
                ),
              );
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty) {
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
                    Text("No hay datos disponibles para tu busqueda"),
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
                return Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: tema.cardColor,
                    border: Border.all(color: tema.dividerColor),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final anchoImagen = constraints.maxWidth * 0.40;

                      return IntrinsicHeight(
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              PageRouteBuilder(
                                transitionDuration: Duration(milliseconds: 200),
                                reverseTransitionDuration: Duration(
                                  microseconds: 200,
                                ),
                                pageBuilder:
                                    (
                                      context,
                                      animation,
                                      secondaryAnimation,
                                    ) => LoadScreen(
                                      id: showData[index]["id"],
                                      datosName: showData[index]["nombre"],
                                      datosUbicacion:
                                          showData[index]["ubicacion"],
                                      datosCoords:
                                          '${showData[index]["ubicacion_fisica"]["punto"]["coordinates"][1]}, ${showData[index]["ubicacion_fisica"]["punto"]["coordinates"][0]}',
                                      datosImage: showData[index]['imagen_url'] ?? showData[index]["imagen_url"],
                                      datosdescr:
                                          showData[index]['descripcion'],
                                      datosDom: showData[index]['domicilio'],
                                    ),
                                transitionsBuilder:
                                    (
                                      context,
                                      animation,
                                      secondaryAnimation,
                                      child,
                                    ) {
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
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              SizedBox(
                                width: anchoImagen,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child:
                                      showData[index]['imagen_url'] != null &&
                                          showData[index]['imagen_url']
                                              .toString()
                                              .trim()
                                              .isNotEmpty
                                      ? Image.network(
                                          '${showData[index]['imagen_url']}',
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                                return Center(
                                                  child: Icon(
                                                    Icons.school,
                                                    size: 60,
                                                  ),
                                                );
                                              },
                                        )
                                      : Container(
                                          color: Colors.grey.shade300,
                                          width: anchoImagen,
                                          child: Icon(
                                            Icons.image,
                                            size: 40,
                                            color: Colors.grey.shade600,
                                          ),
                                        ),
                                ),
                              ),

                              SizedBox(width: 10),

                              Expanded(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${showData[index]["nombre"]}',
                                      style: TextStyle(
                                        color: tema.primaryColor,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),

                                    Text(
                                      '${showData[index]["descripcion"]}',
                                      style: TextStyle(color: tema.hoverColor),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),

                                    Text(
                                      '${showData[index]["ubicacion"]}',
                                      style: TextStyle(color: tema.hoverColor),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),

                                    Text(
                                      '${showData[index]["domicilio"]}',
                                      style: TextStyle(color: tema.hoverColor),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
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
    );
  }

  Future<List> llamarUrl() async {
    var url = "https://uasbicate-back.onrender.com/api/v1/unidades-regionales";
    final respuesta = await get(Uri.parse(url));
    final _respuestajson = json.decode(respuesta.body);

    return _respuestajson['data'];
  }

  void cambiarmodo(bool modoclaro) async{
    SharedPreferences modo = await SharedPreferences.getInstance();
    modo.setBool('lightmode', modoclaro);
  }
}
