import 'package:flutter/material.dart';
import 'package:uasbicate_mobile_app/src/details_page.dart';

class SplashScreen extends StatefulWidget {

  var datosName;
  var datosUbicacion;
  var datosCoords;
  var datosImage;
  var datosdescr;
  var datosDom;
  var datosPolygon;
  var datoEncargado;
  var datoHorario;

  SplashScreen({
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
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(
      Duration(milliseconds: 1000),
      
      () {
        if (!mounted) return;
        Navigator.pushReplacement(
          context, PageRouteBuilder(
            transitionDuration: Duration(milliseconds: 200),
            reverseTransitionDuration: Duration(microseconds: 200),
            pageBuilder: (context, animation, secondaryAnimation) => DetailsPage(
              datosName: widget.datosName,
              datosUbicacion: widget.datosUbicacion,
              datosCoords: widget.datosCoords,
              datosImage: widget.datosImage,
              datosdescr: widget.datosdescr,
              datosDom: widget.datosDom,
            )
          )
        );
      }
    );
    
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(  
      backgroundColor: Color.fromARGB(255, 38, 41, 54),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircularProgressIndicator()
          ],
        ),
      ),
    );
  }
}