import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:uasbicate_mobile_app/src/facultad_tile.dart';
import 'package:uasbicate_mobile_app/src/map_component.dart';

class DetailsPage extends StatefulWidget {
  var datosName;
  var datosUbicacion;
  var datosCoords;
  var datosImage;
  var datosdescr;
  var datosDom;

  DetailsPage({
    this.datosName,
    this.datosUbicacion,
    this.datosImage,
    this.datosCoords,
    this.datosdescr,
    this.datosDom,
  });

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  //Estado inicial de las variables  
  String jsonaabrir = 'lib/assets/facultades_prueba.json'; //json que se va a abrir
  bool mostrarlista = true; //Define si se va a abrir una lista
  double tamanoimagen = 400;
  final DraggableScrollableController sheetcontrole = DraggableScrollableController();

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
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          'UbiUAS',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        shape: Border(
          bottom: BorderSide(
            color: Color.fromARGB(255, 133, 100, 13), // Color del borde
            width: 2.0, // Grosor del borde
          ),
        ),
        centerTitle: true,
        backgroundColor: Color.fromARGB(255, 10, 17, 28),
        elevation: 8,
      ),
      body: Stack(
        children: [
          //Contenedor para el mapa
          Container(
            color: Color.fromARGB(255, 38, 41, 54),
            child: Center(
              child: MapComponent(coords: coordsActual, nombre: nombreActual, zoom: zoomActual,),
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
                  color: Color.fromARGB(255, 30, 41, 57),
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
                      clipBehavior: Clip.antiAlias,
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        //border: Border.all(color: Color.fromARGB(255, 133, 100, 13), width: 2)
                      ),
                      child: Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              textAlign: TextAlign.start,
                              widget.datosName,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                            ),
                            Text(
                              textAlign: TextAlign.start,
                              widget.datosDom,
                              style: TextStyle(
                                color: Color.fromARGB(255, 96, 103, 129),
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                            ),
                            SizedBox(height: 15),
                              Center(
                                child: Container(
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Image.network(widget.datosImage, width: tamanoimagen),
                                ),
                              )
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    //Lista de elementos
                    if (mostrarlista)
                    FutureBuilder(
                      future: DefaultAssetBundle.of(context)
                          .loadString(jsonaabrir),
                      initialData: [],
                      builder: (BuildContext context, AsyncSnapshot snapshot) {
                        var showData = json.decode(snapshot.data.toString());
                        return Column(
                          children: List.generate(showData.length, (index) {
                            return Padding(
                              padding: EdgeInsetsGeometry.only(bottom: 10),
                              child: TileListSeleccion(
                                datoNom: showData[index]["nombre"],
                                dataDescr: showData[index]["descripcion"],
                                datoImg: showData[index]["imagen"],
                                datoUbi: showData[index]["ubicacion"],
                                datocoord: showData[index]["coordenadas"],
                                datodom: showData[index]["domicilio"],
                                
                                onTap: (){
                                  print("Seleccionams: ${showData[index]['nombre']}");
                                  
                                  //Actualizamos el componente con la nueva info
                                  actualizarlista(showData[index]);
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
  cambiarinfo(dyn){
    
    setState(() {
      widget.datosName = "Cambioooo";
    });
  }

  //Esta funcion creará nuevamente la lista
  actualizarlista(dynamic showData) {
    sheetcontrole.animateTo(
      0.5,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    setState(() {
      jsonaabrir = 'lib/assets/areas_prueba.json';
    });

    //Actualizamos la info de la cabecera
    actualizarinfo(showData);

  }

  actualizarinfo(dynamic showData) async {
    setState(() {
      widget.datosName = showData["nombre"];
      widget.datosImage = showData["imagen"];
      widget.datosDom = showData["descripcion"];
      tamanoimagen = 100;

      if(showData['coordenadas']!= null){
        coordsActual = showData['coordenadas'];
        nombreActual = showData['nombre'];
        zoomActual = 18;
        
      }
    });
    
  }

  dibujarMapa(){

  }

 
}
