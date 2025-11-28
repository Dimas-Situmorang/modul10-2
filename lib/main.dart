import 'package:flutter/material.dart';
import 'pages/main_page.dart';
import 'pages/profile_page.dart';
import 'pages/settings_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas Praktikum',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      // Navigasi Named Routes
      initialRoute: '/',
      routes: {
        '/': (context) => const MainPage(),         // Halaman Tab Bar
        '/profile': (context) => const ProfilePage(),   // Halaman Full
        '/settings': (context) => const SettingsPage(), // Halaman Full
      },
    );
  }
}



