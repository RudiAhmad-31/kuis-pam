import 'package:flutter/material.dart';

class KonversiWaktuScreen extends StatefulWidget {
  @override
  _KonversiWaktuScreenState createState() => _KonversiWaktuScreenState();
}

class _KonversiWaktuScreenState extends State<KonversiWaktuScreen> {
  final _wibController = TextEditingController();
  String? _hasil;

  void _konversiWaktu() {
  final inputText = _wibController.text;

  if (inputText.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Input tidak boleh kosong')),
    );
    return;
  }

  // Pisahkan berdasarkan tanda ':'
  final parts = inputText.split(':');
  if (parts.length != 2) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Format harus jam:menit, misal 13:45')),
    );
    return;
  }

  final int? jam = int.tryParse(parts[0]);
  final int? menit = int.tryParse(parts[1]);

  if (jam == null || menit == null || jam < 0 || jam > 23 || menit < 0 || menit > 59) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Masukkan jam 0–23 dan menit 0–59')),
    );
    return;
  }

  // WIB (as is)
  final wib = TimeOfDay(hour: jam, minute: menit);

  // Tambah 1 jam untuk WITA
  final wita = TimeOfDay(hour: (jam + 1) % 24, minute: menit);

  // Tambah 2 jam untuk WIT
  final wit = TimeOfDay(hour: (jam + 2) % 24, minute: menit);

  setState(() {
    _hasil = "WIB: ${wib.format(context)}\n"
             "WITA: ${wita.format(context)}\n"
             "WIT: ${wit.format(context)}";
  });
}


  @override
  void dispose() {
    _wibController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Konversi Waktu')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _wibController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Masukkan jam (0-23) WIB',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _konversiWaktu,
              child: Text('Konversi'),
            ),
            SizedBox(height: 20),
            if (_hasil != null)
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    _hasil!,
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
