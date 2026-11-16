import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:uasbicate_mobile_app/src/map_component.dart';

class DetailsPage extends StatelessWidget {
  var datosName;
  var datosUbicacion;
  var datosCoords;
  var datosImage;

  DetailsPage({
    this.datosName,
    this.datosUbicacion,
    this.datosImage,
    this.datosCoords
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          'UASbicate',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        shape: Border(
          bottom: BorderSide(
            color: Color.fromARGB(255, 133, 100, 13), // Color del borde
            width: 2.0,         // Grosor del borde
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
              child:MapComponent(coords: datosCoords, nombre: datosName)
            ),
          ),

          //Panel deslizable
          DraggableScrollableSheet(
            initialChildSize: 0.5,
            minChildSize: 0.12,
            maxChildSize: 0.9,

            snap: true,
            snapSizes: [0.5],
            snapAnimationDuration: Duration(microseconds: 200),

            builder: (context, scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 30, 41, 57),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(20)
                  )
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
                          borderRadius: BorderRadius.circular(10)
                        ),
                      ),
                    ),
                    

                    //Lista de elementos
                    ...List.generate(3, (index){
                      return ListTile(
                        title: Text(
                          "Lista",
                          style: TextStyle(color: Colors.white),
                        ),
                      );
                    })
                  ],
                ),
              );
            },
          )
        ],
      ),
    );
  }
}