import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profil"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Foto Profil
            CircleAvatar(
              radius: 60, // ukuran lingkaran
              backgroundImage: AssetImage("assets/images/profile.jpg"),
            ),
            SizedBox(height: 20),

            // Data Diri
            Text(
              "Nama: Rudi Idur",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              "NIM: 123456789",
              style: TextStyle(fontSize: 16),
            ),
            Text(
              "Tempat, Tanggal Lahir: Jakarta, 01 Januari 2000",
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            Text(
              "Hobi: Membaca & Coding",
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
