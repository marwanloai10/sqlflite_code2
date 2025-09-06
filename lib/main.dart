import 'package:flutter/material.dart';
import 'package:task02/addnote.dart';
import 'package:task02/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowMaterialGrid: false,
      debugShowCheckedModeBanner: false,
      home: home(),
      routes: {
        "addnote" : (context)=> Addnote()
      },

    );
  }
}
