import 'dart:async';
import 'dart:convert';


import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:uasbicate_mobile_app/src/facultad_tile.dart';
import 'package:uasbicate_mobile_app/src/map_component.dart';
import 'package:uasbicate_mobile_app/src/searchBar.dart';
import 'package:uasbicate_mobile_app/src/theme_controller.dart';
import 'package:url_launcher/url_launcher.dart';

// ignore: must_be_immutable
class DetailsPage extends StatefulWidget {
  var id;
  var datosName;
  var datosUbicacion;
  var datosCoords;
  var datosImage;
  var datosdescr;
  var datosDom;
  var datosPolygon;
  var datoEncargado;
  var datoHorario;
  var datoPiso;

  DetailsPage({
    this.id,
    this.datosName,
    this.datosUbicacion,
    this.datosImage,
    this.datosCoords,
    this.datosdescr,
    this.datosDom,
    this.datosPolygon,
    this.datoEncargado,
    this.datoHorario,
    this.datoPiso,
  });

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  //Estado inicial de las variables
  String urlabrir =
      'https://uasbicate-back.onrender.com/api/v1/unidades-regionales'; //json que se va a abrir
  String hijos = "puntos-interes"; //Hijos del area
  bool mostrarlista = true; //Define si se va a abrir una lista
  double tamanoimagen = 100;
  final DraggableScrollableController sheetcontrole =
      DraggableScrollableController();

  //Controladores iniciales del mapa
  late String coordsActual;
  late String nombreActual;
  late double zoomActual;
  late Future<List> listaFuture;
  late List<Map<String, dynamic>> puntosInteres = [];
  late String idFiltro;

  List<dynamic> historial = [];
  List<dynamic> dataInfo = [];

  Timer? _debounce;
  final TextEditingController _searchController = TextEditingController();

  @override
  @override
  void initState() {
    super.initState();
    coordsActual = widget.datosCoords;
    nombreActual = widget.datosName;
    idFiltro = widget.id.toString();

    //Hacemos la llamada inicial a la ap
    
    crearMarcadores();

    zoomActual = 16;
  }

  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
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
                puntosInteres: puntosInteres,
              ),
            ),
          ),

          //Barra de busqueda
           Positioned(
            top: 5,
            left: 15,
            right: 15,
            child: Searchbarra(
              idfiltro: '1',
              onTap: (showData) {
                recibirinfo(showData);
              },
            )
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

                    if (historial.isNotEmpty)
                      GestureDetector(
                        onTap: volver,
                        child: Container(
                          padding: EdgeInsets.only(right: 10),
                          alignment: Alignment(1, 0),
                          child: Text(
                            "Atras",
                            style: TextStyle(
                              color: tema.primaryColor,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ),

                      Container(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: tema.cardColor,
                          side: BorderSide(color: tema.dividerColor, width: 1),
                          elevation: 0
                        ),
                        onPressed: (){
                          abrirComoLlegar(
                            coordsActual
                          );
                        }, 
                        icon: Icon(Icons.directions, color: tema.primaryColor,),
                          label: Text("Cómo llegar", style: TextStyle(color: tema.primaryColor),),
                      ),
                    ),

                    //Informacion de la seleccion
                    Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: tema.scaffoldBackgroundColor,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: tema.dividerColor, width: 1),
                      ),

                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (widget.datosImage != null )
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
                                    errorBuilder: (context, error, stackTrace) {
                                      return Icon(
                                        Icons.image_not_supported_outlined,
                                      );
                                    },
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
                                    widget.datosUbicacion ??
                                        widget.datosDom ??
                                        widget.datosdescr ??
                                        '',
                                    style: TextStyle(
                                      color: tema.hoverColor,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 2,
                                  ),
                                  //Si la seleccion tiene informacion sobre encargado u horarios o la mostraremos

                                  if (widget.datoEncargado != null ||
                                      widget.datoHorario != null ||
                                      widget.datoPiso != null)
                                    Container(
                                      alignment: Alignment(-1, 0),

                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          if (widget.datoEncargado != null)
                                            SizedBox(
                                              width:
                                                  MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  1,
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
                                              width:
                                                  MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  1,
                                              child: Text(
                                                textAlign: TextAlign.start,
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
                                          
                                          if (widget.datoPiso != null)
                                            SizedBox(
                                              width:
                                                  MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  1,
                                              child: Text(
                                                textAlign: TextAlign.start,
                                                'Piso ${widget.datoPiso + 1 ?? ''} ',
                                                style: TextStyle(
                                                  color: tema.hoverColor,
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                overflow: TextOverflow.ellipsis,
                                                maxLines: 2,
                                              ),
                                            ),

                                          if (widget.datoHorario == null)
                                          SizedBox(
                                              width:
                                                  MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  1,
                                              child: Text(
                                                textAlign: TextAlign.start,
                                                widget.datosdescr ?? '',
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
                                    ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 15),

                        ],
                      ),
                    ),

                    SizedBox(height: 10),
                    //Lista de elementos
                    if (mostrarlista)
                      FutureBuilder(
                        future: listaFuture, //Asignamo la info al future
                        initialData: [],
                        builder: (BuildContext context, AsyncSnapshot<List> snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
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
                                  Text(
                                    "Error al cargar los datos: ${snapshot.error}",
                                  ),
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
                                  Text(
                                    "No hay datos disponibles para tu busqueda",
                                  ),
                                ],
                              ),
                            );
                          }
                          var showData = snapshot.data!;
                          return Column(
                            children: List.generate(showData.length, (index) {
                              return Padding(
                                padding: EdgeInsetsGeometry.only(bottom: 10),
                                child: TileListSeleccion(
                                  datoNom: showData[index]["nombre"],
                                  dataDescr: showData[index]["descripcion"],
                                  datoImg: showData[index]["imagen_url"],
                                  datoUbi: showData[index]["ubicacion"],
                                  datocoord:
                                      showData[index]["ubicacion_fisica"]?["punto"]?["coordinates"] ==
                                          null
                                      ? null
                                      : '${showData[index]["ubicacion_fisica"]["punto"]["coordinates"][1]}, ${showData[index]["ubicacion_fisica"]["punto"]["coordinates"][0]}',
                                  datodom: showData[index]["domicilio"],

                                  onTap: () {
                                    //Actualizamos el componente con la nueva info
                                    if (showData[index]['navegacion']['recurso_hijos'] !=
                                        null) {
                                      actualizarlista(showData[index]);
                                    } else {
                                      actualizarinfo(showData[index]);
                                    }
                                    //Si hay area deibujaremos un poligono
                                    if (showData[index]["ubicacion_fisica"] !=
                                        null) {
                                      if (showData[index]["ubicacion_fisica"]["superficie"] !=
                                          null) {
                                        dibujarMapa(
                                          showData[index]["ubicacion_fisica"]["superficie"]["coordinates"][0][0],
                                        );
                                      }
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
      widget.id = showData['id'];
      if (showData['categoria'] == null) {
        hijos = showData['navegacion']['recurso_hijos'];

        urlabrir = 'https://uasbicate-back.onrender.com/api/v1/areas';
        //Hacemos la llamada a la api desde aquí
        //Si se va a reconstruir la lista es necesario llamarla
        //Pero si solo se va a actualizar la info sin nuevas llamadas, no es necesario hacerla
        //Si dejabamos que el state se encargara de esto, cualquier movimiento en la app iba a hacer una llamada aín si la info de la lista no cambiaba
        guardarHistorial(widget);

        listaFuture = llamarUrl(widget.id, hijos);
      } else if (showData['categoria']['codigo'] == 'facultad') {
        guardarHistorial(widget);

        hijos = "areas";
        //Guardamos la información actual para recuperarla despues
        //guardarHistorial(widget, showData);
        urlabrir = 'https://uasbicate-back.onrender.com/api/v1/puntos-interes';
        listaFuture = llamarUrl(widget.id, hijos);
      }
    });

    //Actualizamos la info de la cabecera
    actualizarinfo(showData);
  }

  void actualizarinfo(dynamic showData) async {
    if (showData["ubicacion_fisica"] != null) {
      bajarDragableScroll();
    }
    setState(() {
      widget.datosName = showData["nombre"];
      widget.datosImage = showData["imagen_url"] ?? showData["imagen_url"] ?? widget.datosImage;
      widget.datosDom = showData["domicilio"];
      widget.datoEncargado = showData["encargado"];
      widget.datoHorario = showData["horarios"];
      widget.datosdescr = showData["descripcion"];
      widget.datosUbicacion = showData["ubicacion"];
      widget.datoPiso = showData["piso"];

      tamanoimagen = 100;

      if (showData["ubicacion_fisica"] != null) {
        coordsActual =
            '${showData["ubicacion_fisica"]["punto"]["coordinates"][1]}, ${showData["ubicacion_fisica"]["punto"]["coordinates"][0]}';
        nombreActual = showData['nombre'];
        zoomActual = 18;
      }
    });
  }

  void guardarHistorial(DetailsPage widget) {
    //Guardamos la lita actual
    historial.add(listaFuture);
    var _showData = <String, dynamic>{};
    _showData["nombre"] = widget.datosName;
    _showData["imagen_url"] = widget.datosImage;
    _showData["logotipo_url"] = widget.datosImage;
    _showData["domicilio"] = widget.datosDom;
    _showData["encargado"] = widget.datoEncargado;
    _showData["horarios"] = widget.datoHorario;
    _showData["descripcion"] = widget.datosdescr;
    _showData["ubicacion"] = widget.datosUbicacion;
    //Guardamos la informacion de la seleccion actual
    dataInfo.add(_showData);
  }

  //Metodo para controlar el DragableScroll
  void bajarDragableScroll() {
    sheetcontrole.animateTo(
      0.5,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  //Este metodo se llama cuando se debe dibujar un poligono en el mapa
  void dibujarMapa(dynamic area) {
    setState(() {
      widget.datosPolygon = area;
    });
  }

  //Metodo que llama a la url de la api

  Future<List> llamarUrl(id, String hijos) async {
    var url = '$urlabrir/$id/$hijos';
    final respuesta = await get(Uri.parse(url));
    final _respuestajson = json.decode(respuesta.body);

    return _respuestajson['data'];
  }

  //Vuelve a un estado anterior de la informacion
  void volver() {
    setState(() {
      listaFuture = historial.removeLast();
      var _showData = dataInfo.removeLast();
      actualizarinfo(_showData);
    });
  }

  //Metodo que se llama cuando se realiza una busqueda, para mostrar la info
  void recibirinfo(dynamic showData) {
    if (showData['navegacion']['recurso_hijos'] != null) {
      actualizarlista(showData);
    } else {
      actualizarinfo(showData);
    }
    //Si hay area deibujaremos un poligono
    if (showData["ubicacion_fisica"] != null) {
      if (showData["ubicacion_fisica"]["superficie"] != null) {
        dibujarMapa(
          showData["ubicacion_fisica"]["superficie"]["coordinates"][0][0],
        );
      }
    }
  }

  void crearMarcadores() async{
    listaFuture = llamarUrl(widget.id, hijos);

    /*
     final List<Map<String, dynamic>> nuevosMarcadores = [];

    for (var elemento in await listaFuture){
      final punto = elemento['ubicacion_fisica']?['punto'];

      if (punto == null) continue;

      final coordenadas = punto['coordinates'];
      nuevosMarcadores.add({
        'id': elemento['id'].toString(),
        'nombre': elemento['nombre'],
        'latitud': coordenadas[1],
        'longitud': coordenadas[0],
      });
    }
    if (!mounted) return;

    setState(() {
      puntosInteres = nuevosMarcadores;
    });
    */
  }

   Future<void> abrirComoLlegar(String coords) async {
    final coordenadas = coords.split(',');
    final latitud = coordenadas[0];
    final longitud = coordenadas[1];
    final Uri url = Uri.parse(
      'https://www.google.com/maps/dir/?api=1'
      '&destination=$latitud,$longitud'
      '&travelmode=driving'
    );

    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception('No se pudo abrir Google Maps');
    }
  }
}
