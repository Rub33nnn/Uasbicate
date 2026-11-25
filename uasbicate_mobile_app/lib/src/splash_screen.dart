import 'package:flutter/material.dart';
import 'package:uasbicate_mobile_app/select_ua.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(
      Duration(milliseconds: 2000),
      () => Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => Listview_UA())
      )
    );
    super.initState();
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
              'UbiUAS',
              style: TextStyle(
                fontSize: 50,
                color: tema.primaryColor,
                fontWeight: FontWeight.bold
              ),
            ),
            SizedBox(height: 50,),
            CircularProgressIndicator()
          ],
        ),
      ),
    );
  }
}