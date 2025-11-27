import 'package:flutter/material.dart';
import 'package:jawab_app/dahboard_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Jawab App",
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,         
        appBarTheme: const AppBarTheme(               
          backgroundColor: Color(0xFFAB6DF0),
          foregroundColor: Colors.white,
        ),
        useMaterial3: true,
      ),
      home: DashboardScreen(),
    );
  }
}


 
