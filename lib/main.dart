import 'package:flutter/material.dart';
import 'screens/home_screen.dart'; // Yeni evini gösteriyoruz

void main() {
  runApp(const MyApp());
}

// MyApp: Uygulamanın değişmez çerçevesi (Stateless)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Temayı buraya taşıyalım, constants'dan çekebilirsin
        useMaterial3: true,
      ),
      home: const HomeScreen(), // İŞTE BU KADAR!
    );
  }
}