import 'package:flutter/material.dart';
import 'login_screen.dart'; 
// Jika kamu punya welcome_screen.dart, kamu bisa ganti import dan home-nya ke WelcomeScreen.

void main() => runApp(const RecipeApp());

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Resep App',
      theme: ThemeData(
        primaryColor: const Color(0xFFE23E3E),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      // Memulai aplikasi dari halaman Login
      home: const LoginScreen(), 
    );
  }
}