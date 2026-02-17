import 'package:flutter/material.dart';
import 'package:randomdogimagegenerator/screens/dog_home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Random Dog Image Generator',
      home: DogHomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
