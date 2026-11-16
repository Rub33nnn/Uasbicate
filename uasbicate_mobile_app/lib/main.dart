import 'package:flutter/material.dart';
import 'package:uasbicate_mobile_app/select_ua.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: Color.fromARGB(255, 30, 41, 57),
        canvasColor: Color.fromARGB(255, 30, 41, 57)
      ),
      title: 'UASbicate',
      color: Color.fromARGB(255, 30, 41, 57),
      home: Listview_UA(),
    );
  }
}


