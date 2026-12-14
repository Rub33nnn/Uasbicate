//import 'dart:nativewrappers/_internal/vm/lib/ffi_allocation_patch.dart';
import 'package:flutter/material.dart';

//import 'package:uasbicate_mobile_app/src/details_page.dart';

class TileListSeleccion extends StatelessWidget {
  final String? datoNom;
  final String? dataDescr;
  final String? datoImg;
  final String? datoUbi;
  final String? datocoord;
  final String? datodom;
  final String? datohorarios;
  final String? datoencargado;

  final VoidCallback? onTap;

  TileListSeleccion({
    super.key,
    this.datoNom,
    this.dataDescr,
    this.datoImg,
    this.datoUbi,
    this.datodom,
    this.datocoord,
    this.datoencargado,
    this.datohorarios,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: tema.cardColor,
        border: Border.all(color: tema.dividerColor),
        borderRadius: BorderRadius.circular(10),
      ),

      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: (){},
          splashColor: Colors.blue.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(20),
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            minVerticalPadding: 5,
            minTileHeight: 5,
            leading: datoImg != null
                ? Container(
                    width: 54,
                    height: 54,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.network(
                      //Esto va a cambiar a imagen de la web cuando hagamos el web service
                      datoImg!,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(Icons.school, size: 60);
                      },
                      fit: BoxFit.cover,
                    ),
                  )
                : Icon(Icons.location_on, color: tema.primaryColor, size: 57),
            title: Text(
              datoNom ?? '',
              style: TextStyle(color: tema.primaryColor),
            ),
            subtitle: Text(
              dataDescr ?? datoUbi ?? '',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: tema.hoverColor),
            ),
            //Esto hace un callback a nuestro componente principal
            onTap: onTap,
          ),
        ),
      ),
    );
  }
}
