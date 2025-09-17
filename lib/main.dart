import 'package:flutter/material.dart';
import 'pages/home.dart';
import 'pages/about.dart';
import 'pages/contact.dart';
import 'pages/projects.dart';


void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget{
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: 'Imane Portfolio',debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
      ),

      home: const HomePage(),
    );
  }
}
