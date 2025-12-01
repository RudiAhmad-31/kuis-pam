import 'package:flutter/material.dart';

class CekHariScreen extends StatefulWidget {
  @override
  _CekHariScreenState createState() => _CekHariScreenState();
}

class _CekHariScreenState extends State<CekHariScreen> {
  final TextEditingController _controller = TextEditingController();
  String hasil = "";

  // Daftar hari
  final List<String> hariList = [
    "Senin",
    "Selasa",
    "Rabu",
    "Kamis",
    "Jumat",
    "Sabtu",
    "Minggu"
  ];

  void cekHari() {
    int? angka = int.tryParse(_controller.text);

    if (angka == null || angka <= 0) {
      setState(() {
        hasil = "Input tidak valid!";
      });
      return;
    }

    // Rumus modulus supaya angka > 7 bisa looping
    int index = (angka - 1) % 7; 
    setState(() {
      hasil = "Hari ke-$angka adalah ${hariList[index]}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cek Hari"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Masukkan angka",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: cekHari,
              child: Text("Cek Hari"),
            ),
            SizedBox(height: 20),
            Text(
              hasil,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
