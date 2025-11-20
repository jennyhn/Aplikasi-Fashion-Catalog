import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const FashionApp());
}

class FashionApp extends StatelessWidget {
  const FashionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fashion Catalog',
      theme: ThemeData(
        colorScheme: const ColorScheme.light(
          primary: Color(0xFFC04040),
          secondary: Color(0xFFE8C6C6),
        ),
        scaffoldBackgroundColor: Color(0xFFF9F5F5),
        useMaterial3: true,
        fontFamily: "Poppins",
      ),
      home: const HomePage(),
    );
  }
}
