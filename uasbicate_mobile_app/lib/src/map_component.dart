import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapComponent extends StatelessWidget {
  final String coords;
  final String nombre;

  const MapComponent({
    super.key,
    required this.coords,
    required this.nombre,
  });

  List<String> get coordenadas => coords.split(',');

  double get lat => double.parse(coordenadas[0].trim()); 
  double get long => double.parse(coordenadas[1].trim()); 

  LatLng get ubicacioninicial => LatLng(lat, long);

  Set<Marker> get marcadores => {
    Marker(
      markerId: const MarkerId('unidad_academica'),
      position: ubicacioninicial,
      infoWindow: InfoWindow(
        title: nombre,
        snippet: 'Prueba',
      ),
    ),
  };

  @override
  Widget build(BuildContext context) {
    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: ubicacioninicial,
        zoom: 15,
      ),
      markers: marcadores,
      mapType: MapType.normal,
    );
  }
}