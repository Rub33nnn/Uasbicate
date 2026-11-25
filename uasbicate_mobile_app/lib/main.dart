import 'package:flutter/material.dart';
import 'package:uasbicate_mobile_app/src/colores_app.dart';
import 'package:uasbicate_mobile_app/src/splash_screen.dart';
import 'package:uasbicate_mobile_app/src/theme_controller.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await ThemeController.cargarTema();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final colores = ColoresApp();

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.themeMode,
      builder: (context, modo, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
        //tema claro
        theme: ThemeData(
          brightness: Brightness.light,
          scaffoldBackgroundColor: colores.lightcolorFondo,
          primaryColor: colores.lightcolorTextoPrincipal,
          hoverColor: colores.lightcolorTextoSecundario,
          cardColor: colores.lightcolorElemento,
          dividerColor: Color.fromARGB(255, 210, 210, 210),
          highlightColor: colores.lightbordeDestacado,
          appBarTheme: AppBarTheme(
            backgroundColor: colores.lightcolorAppBar,
            foregroundColor: colores.lightcolorTextoPrincipal,
            shape: Border(
              bottom: BorderSide(color: colores.lightbordeDestacado),
            ),
          )
        ),
        //tema oscuro
        darkTheme: ThemeData( 
          brightness: Brightness.dark,
          scaffoldBackgroundColor: colores.darkcolorFondo,
          primaryColor: colores.darkcolorTextoPrincipal,
          hoverColor: colores.darkcolorTextoSecundario,
          dividerColor:colores.darkborde,
          cardColor: colores.darkcolorElemento,
          highlightColor: colores.darkbordeDestacado,
          appBarTheme: AppBarTheme(
            backgroundColor: colores.darkcolorAppBar,
            foregroundColor: colores.darkcolorTextoPrincipal,
            shape: Border(
              bottom: BorderSide(color: colores.darkbordeDestacado),
            ),
          )
        ),
        themeMode: modo,
        title: 'UASbicate',
        color: Color.fromARGB(255, 30, 41, 57),
        home: SplashScreen(),
      );  
      },
    );
  }
}


