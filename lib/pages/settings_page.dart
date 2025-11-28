import 'package:flutter/material.dart';
import '../widgets/action_button.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.settings, size: 100, color: Colors.grey),
            const SizedBox(height: 20),
            const Text("Versi Aplikasi 1.0.0"),
            const Spacer(),
            
            // Tombol Back (Navigasi pop)
            ActionButton(
              text: "Kembali ke Menu",
              icon: Icons.arrow_back,
              color: Colors.lightBlue,
              onPressed: () {
                Navigator.pop(context); 
              },
            ),
          ],
        ),
      ),
    );
  }
}

