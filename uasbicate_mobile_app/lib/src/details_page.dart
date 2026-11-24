import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:uasbicate_mobile_app/src/colores_app.dart';
import 'package:uasbicate_mobile_app/src/drawer_component.dart';
import 'package:uasbicate_mobile_app/src/facultad_tile.dart';
import 'package:uasbicate_mobile_app/src/map_component.dart';

class DetailsPage extends StatefulWidget {
  var datosName;
  var datosUbicacion;
  var datosCoords;
  var datosImage;
  var datosdescr;
  var datosDom;
  var datosPolygon;
  var datoEncargado;
  var datoHorario;

  DetailsPage({
    this.datosName,
    this.datosUbicacion,
    this.datosImage,
    this.datosCoords,
    this.datosdescr,
    this.datosDom,
    this.datosPolygon,
    this.datoEncargado,
    this.datoHorario,
  });

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  //Estado inicial de las variables
  String jsonaabrir =
      'lib/assets/facultades_prueba.json'; //json que se va a abrir
  bool mostrarlista = true; //Define si se va a abrir una lista
  double tamanoimagen = 100;
  final DraggableScrollableController sheetcontrole =
      DraggableScrollableController();

  //Controladores iniciales del mapa
  late String coordsActual;
  late String nombreActual;
  late double zoomActual;

  @override
  @override
  void initState() {
    super.initState();
    coordsActual = widget.datosCoords;
    nombreActual = widget.datosName;
    zoomActual = 16;
  }

  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color:  Colors.white),
        title: Text(
          'UbiUAS',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        shape: Border(
          bottom: BorderSide(
            color: tema.highlightColor, // Color del borde
            width: 2.0, // Grosor del borde
          ),
        ),
        centerTitle: true,
        backgroundColor: tema.appBarTheme.backgroundColor,
        elevation: 8,
      ),
      body: Stack(
        children: [
          //Contenedor para el mapa
          Container(
            color: tema.scaffoldBackgroundColor,
            child: Center(
              child: MapComponent(
                coords: coordsActual,
                nombre: nombreActual,
                zoom: zoomActual,
                polygon: widget.datosPolygon,
              ),
            ),
          ),

          //Panel deslizable
          DraggableScrollableSheet(
            initialChildSize: 0.5,
            minChildSize: 0.12,
            maxChildSize: 1,

            snap: true,
            snapSizes: [0.5],
            snapAnimationDuration: Duration(microseconds: 200),
            controller: sheetcontrole,

            builder: (context, scrollController) {
              return Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: tema.cardColor,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),

                child: ListView(
                  physics: BouncingScrollPhysics(),
                  controller: scrollController,
                  children: [
                    //Aparentemente el indicador de arrastre no viene propiamente en el componente
                    //Hay que agregarlo a manita xDDDD
                    Center(
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: 12),
                        width: 85,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),

                    //Informacion de la seleccion
                    Container(
                      padding: EdgeInsets.all(5),
                      
                      decoration: BoxDecoration(
                        color: tema.scaffoldBackgroundColor,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Color.fromARGB(255, 68, 68, 68), width: 1),
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromARGB(255, 0, 0, 0).withValues(alpha: 0.5),
                            spreadRadius: 0,
                            blurRadius: 7,
                            offset: Offset(0, 0),
                          )
                        ]
                      ),
                      child: Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          
                          children: [
                            if (widget.datosImage != null)
                              Expanded(
                                flex: 1,
                                child: Center(
                                  child: Container(
                                    padding: EdgeInsets.all(0),
                                    clipBehavior: Clip.antiAlias,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Image.network(
                                      widget.datosImage,
                                      
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            Expanded(
                              flex: 2,
                              child: Container(
                                padding: EdgeInsets.only(left: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                      Text(
                                      textAlign: TextAlign.start,
                                      widget.datosName ?? '', 
                                      style: TextStyle(
                                        color: tema.primaryColor,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 2,
                                    ),
                                    Text(
                                      textAlign: TextAlign.start,
                                      widget.datosDom ?? widget.datosdescr ?? widget.datosUbicacion ?? '',
                                      style: TextStyle(
                                        color: tema.hoverColor,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 2,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(height: 15),
                            
                          ],
                        ),
                      ),
                    ),
                    //Si la seleccion tiene informacion sobre encargado u horarios o la mostraremos
                    if (widget.datoEncargado != null ||
                        widget.datoHorario != null)
                      Row(
                        children: [
                          if (widget.datoEncargado != null)
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.45,
                              child: Text(
                                textAlign: TextAlign.start,
                                'Encargado: ${widget.datoEncargado ?? ''} ',
                                style: TextStyle(
                                  color: tema.hoverColor,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                              ),
                            ),
                          
                          if (widget.datoHorario != null)
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.45,
                            child: Text(
                              textAlign: TextAlign.end,
                              'Horario de atencion: ${widget.datoHorario ?? ''} ',
                              style: TextStyle(
                                color: tema.hoverColor,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                            ),
                          ),
                        ],
                      ),

                    SizedBox(height: 10),
                    //Lista de elementos
                    if (mostrarlista)
                      FutureBuilder(
                        future: DefaultAssetBundle.of(context)
                            .loadString(jsonaabrir),
                        initialData: [],
                        builder:
                            (BuildContext context, AsyncSnapshot snapshot) {
                              var showData = json.decode(
                                snapshot.data.toString(),
                              );
                              return Column(
                                children: List.generate(showData.length, (
                                  index,
                                ) {
                                  return Padding(
                                    padding: EdgeInsetsGeometry.only(
                                      bottom: 10,
                                    ),
                                    child: TileListSeleccion(
                                      datoNom: showData[index]["nombre"],
                                      dataDescr: showData[index]["descripcion"],
                                      datoImg: showData[index]["imagen"],
                                      datoUbi: showData[index]["ubicacion"],
                                      datocoord: showData[index]["coordenadas"],
                                      datodom: showData[index]["domicilio"],

                                      onTap: () {
                                        //Actualizamos el componente con la nueva info
                                        if (showData[index]['tipo'] ==
                                                'grupo' ||
                                            (showData[index]['tipo'] ==
                                                'facultad')) {
                                          actualizarlista(showData[index]);
                                        } else {
                                          actualizarinfo(showData[index]);
                                        }
                                        //Si hay area deibujaremos un poligono
                                        print(showData[index]);

                                        if (showData[index]["area"] != null) {
                                          dibujarMapa(showData[index]["area"]);
                                        }
                                      },
                                    ),
                                  );
                                }),
                              );
                            },
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      
    );
  }

  //Esta funcion creará nuevamente la lista
  void actualizarlista(dynamic showData) {
    if (showData['coordenadas'] != null) {
      bajarDragableScroll();
    }

    setState(() {
      if (showData['tipo'] == 'facultad') {
        jsonaabrir = 'lib/assets/areas_prueba.json';
      } else if (showData['tipo'] == 'grupo') {
        jsonaabrir = 'lib/assets/grupos_prueba.json';
      }
    });

    //Actualizamos la info de la cabecera
    actualizarinfo(showData);
  }

  void actualizarinfo(dynamic showData) async {
    if (showData['coordenadas'] != null) {
      bajarDragableScroll();
    }
    setState(() {
      widget.datosName = showData["nombre"];
      widget.datosImage = showData["imagen"];
      widget.datosDom = showData["domicilio"];
      widget.datoEncargado = showData["encargado"];
      widget.datoHorario = showData["horarios"];
      widget.datosdescr = showData["descripcion"];
      widget.datosUbicacion = showData["ubicacion"];

      tamanoimagen = 100;

      if (showData['coordenadas'] != null) {
        coordsActual = showData['coordenadas'];
        nombreActual = showData['nombre'];
        zoomActual = 18;
      }
    });
  }

  void bajarDragableScroll() {
    sheetcontrole.animateTo(
      0.5,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void dibujarMapa(dynamic area) {
    print(area);
    setState(() {
      widget.datosPolygon = area;
    });
  }
}
