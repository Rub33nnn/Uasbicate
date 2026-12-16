import 'package:flutter/material.dart';
import 'package:uasbicate_mobile_app/src/colores_app.dart';
import 'package:uasbicate_mobile_app/src/details_page.dart';

// ignore: must_be_immutable
class LoadScreen extends StatefulWidget {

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

  LoadScreen({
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
  });

  @override
  State<LoadScreen> createState() => _LoadScreenState();
}

//TODO Añade algo para que la app no arranque si no estás conectado a internet
class _LoadScreenState extends State<LoadScreen> {
  final colores = ColoresApp();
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
              id: widget.id,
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
    final tema = Theme.of(context);
    return Scaffold(  
      backgroundColor: tema.scaffoldBackgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Transform.translate(
              offset: const Offset(15, 0),
              child: Image.asset(
                "lib/assets/icon/ubiUasLogo.png",
                width: 200,
                fit: BoxFit.cover,
                alignment: const Alignment(0, 0),
              ),
            ),
            Text(
              'Cargando...',
              style: TextStyle(
                fontSize: 30,
                color: tema.hoverColor,
                fontWeight: FontWeight.bold
              ),
            ),

            CircularProgressIndicator()
          ],
        ),
      ),
    );
  }
}