import 'package:flutter/material.dart';
import '../widgets/action_button.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil Saya')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundColor: Colors.blueGrey,
              child: Icon(Icons.person, size: 60, color: Colors.white),
            ),
            const SizedBox(height: 20),
            const Text(
              "Fadli Sugiardi",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text("NIM: 707012300128", style: TextStyle(color: Colors.grey)),
            const Spacer(),
            
            // Tombol Back 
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

