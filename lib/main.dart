import 'package:flutter/material.dart';
import 'screens/poceten_ekran.dart';


void main() {
  runApp(const ReceptiApp());
}


class ReceptiApp extends StatelessWidget {
  const ReceptiApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe App',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const PocetenEkran(),
    );
  }
}