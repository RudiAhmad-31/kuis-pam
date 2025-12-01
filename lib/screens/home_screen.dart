import 'package:flutter/material.dart';
import 'piramida_screen.dart';
import 'konversi_waktu_screen.dart';
import 'cek_hari_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: Center( // <-- ini bikin konten berada di tengah
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // vertikal tengah
          crossAxisAlignment: CrossAxisAlignment.center, // horizontal tengah
          children: [
            ElevatedButton(
              child: Text("Menu Piramida"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PiramidaScreen()),
                );
              },
            ),
            SizedBox(height: 16),
            ElevatedButton(
              child: Text("Konversi Waktu"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => KonversiWaktuScreen()),
                );
              },
            ),
            SizedBox(height: 16),
            ElevatedButton(
              child: Text("Cek Hari"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CekHariScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
