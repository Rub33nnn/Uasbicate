import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapComponent extends StatefulWidget {
  final String coords;
  final String nombre;
  final double zoom;
  final List<dynamic>? polygon;

  const MapComponent({
    super.key,
    required this.coords,
    required this.nombre,
    required this.zoom,
    this.polygon
  });

  @override
  State<MapComponent> createState() => _MapComponent();
}

class _MapComponent extends State<MapComponent> {
  

  GoogleMapController? mapController;

  List<String> get coordenadas => widget.coords.split(',');

  double get lat => double.parse(coordenadas[0].trim());
  double get long => double.parse(coordenadas[1].trim());

  LatLng get ubicacioninicial => LatLng(lat, long);

  Set<Marker> get marcadores => {
    Marker(
      markerId: const MarkerId('unidad_academica'),
      position: ubicacioninicial,
      infoWindow: InfoWindow(
        title: widget.nombre,
        snippet: "Unidad Los Mochis",
      ),
    ),
  };
  @override
  //Este metodo se llama cuano se actualiza el widget con nueva informacion
  void didUpdateWidget(covariant MapComponent oldWidget) {

    super.didUpdateWidget(oldWidget);

    if(oldWidget.coords != widget.coords || oldWidget.zoom != widget.zoom){
      actualizarCamara();
    }

    if(widget.polygon != null){

    }
  }

  
  Future<void> actualizarCamara() async {
    //Variables para controlar la camara
    const desplazamiento = 50.0; //Desplazamiento aproximado en metros hacia el norte
    const metrosPorGrado = 111320.0; //Metros por grado de latitud

    if (mapController == null) return;

    final partes = widget.coords.split(',');

    final nuevaUbicacion = LatLng(
      double.parse(partes[0].trim()) - (desplazamiento / metrosPorGrado),
      double.parse(partes[1].trim()),
    );

    final camera = CameraPosition(
      target: nuevaUbicacion,
      zoom: widget.zoom
    );

    await mapController!.animateCamera(
      CameraUpdate.newCameraPosition(camera)
    );
  }

  Set <Polygon> get poligonos{
    if(widget.polygon == null){
      return{};
    }
    return{
      Polygon(
        polygonId: PolygonId("Area Facultad"),
        points: [
          for(var punto in widget.polygon!)
          LatLng(punto[1], punto[0])
        ],
        fillColor: Colors.transparent,
        strokeColor: Colors.blue,
        strokeWidth: 2
      )
    };
  }


  
  void moverCamara() {
    mapController?.moveCamera(CameraUpdate.scrollBy(0, 150));
  }


  @override
  Widget build(BuildContext context) {
    const String estiloMapa = '''
      [
        {
          "featureType": "poi.business",
          "elementType": "all",
          "stylers": [
            {
              "visibility": "off"
            }
          ]
        }
      ]
      ''';
    return GoogleMap(
      initialCameraPosition: CameraPosition(target: ubicacioninicial, zoom: 16),
      onMapCreated: (controller) {
        mapController = controller;

        WidgetsBinding.instance.addPostFrameCallback((_) {
          moverCamara();        
        });
      },
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).size.height * 0.1,
      ),
      polygons: poligonos,
      style: estiloMapa,
      markers: marcadores,
      mapType: MapType.normal,
    );
  }
}
