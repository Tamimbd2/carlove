import 'dart:async';
import 'package:flutter/material.dart';
import 'package:getcar/webview_screen.dart';


import 'SplashScreen.dart'; // তোমার SplashScreen.dart path অনুযায়ী

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GetCar',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: SplashScreen(), // প্রথমে SplashScreen দেখাবে
    );
  }
}
