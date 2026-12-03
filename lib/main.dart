import 'package:cipherlab/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const CipherLap());
}

class CipherLap extends StatelessWidget {
  const CipherLap({super.key});

  // This widget is the root of your application
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.black,
        )
      ),
      home: SplashScreen(),
    );
  }
}