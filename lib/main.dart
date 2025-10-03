import 'package:flutter/material.dart';
import 'presentation/pages/detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'atomos',
      theme: ThemeData(

        primarySwatch: Colors.blue,
        useMaterial3: true, // Opcional, para un look más moderno
      ),
      home: const RecipeDetailScreen(),
    );
  }
}