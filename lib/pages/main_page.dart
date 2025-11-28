import 'package:flutter/material.dart';
import '../widgets/action_button.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // Jumlah Tab
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tugas Praktikum'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Home'),
              Tab(icon: Icon(Icons.person), text: 'Profil'),
              Tab(icon: Icon(Icons.settings), text: 'Settings'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            // Tab 1: untuk tampilan Home sederhana
            HomeTabContent(),
            
            // Tab 2: untuk tampilan Profil sederhana
            Center(child: Text("Ini Tab Profil (Preview)")),
            
            // Tab 3: untuk tampilan Settings sederhana
            Center(child: Text("Ini Tab Settings (Preview)")),
          ],
        ),
      ),
    );
  }
}

class HomeTabContent extends StatelessWidget {
  const HomeTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Menu Navigasi",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),
          
          // Tombol ke Halaman Profil 
          ActionButton(
            text: "Buka Halaman Profil Full",
            icon: Icons.person_outline,
            color: Colors.deepOrangeAccent,
            onPressed: () {
              Navigator.pushNamed(context, '/profile'); // [cite: 622]
            },
          ),
          
          // Tombol ke Halaman Settings 
          ActionButton(
            text: "Buka Halaman Pengaturan Full",
            icon: Icons.settings_outlined,
            color: Colors.teal,
            onPressed: () {
              Navigator.pushNamed(context, '/settings'); // [cite: 622]
            },
          ),
        ],
      ),
    );
  }
}

