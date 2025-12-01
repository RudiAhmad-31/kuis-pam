import 'package:flutter/material.dart';

class PiramidaScreen extends StatefulWidget {
  @override
  _PiramidaScreenState createState() => _PiramidaScreenState();
}

class _PiramidaScreenState extends State<PiramidaScreen> {
  final _alasController = TextEditingController();
  final _tinggiController = TextEditingController();

  double? _volume;
  double? _keliling;

  void _hitungPiramida() {
    final alasText = _alasController.text;
    final tinggiText = _tinggiController.text;

    if (alasText.isEmpty || tinggiText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Input tidak boleh kosong')),
      );
      return;
    }

    final double alas = double.tryParse(alasText) ?? 0;
    final double tinggi = double.tryParse(tinggiText) ?? 0;

    if (alas <= 0 || tinggi <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Input harus lebih besar dari 0')),
      );
      return;
    }

    setState(() {
      _volume = (alas * alas * tinggi) / 3;
      _keliling = 4 * alas;
    });
  }

  @override
  void dispose() {
    _alasController.dispose();
    _tinggiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Hitung Piramida')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _alasController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Panjang Sisi Alas (a)',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _tinggiController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Tinggi Piramida (t)',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _hitungPiramida,
              child: Text('Hitung'),
            ),
            SizedBox(height: 20),
            if (_volume != null && _keliling != null) ...[
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Hasil Perhitungan:',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      SizedBox(height: 10),
                      Text('Volume : ${_volume!.toStringAsFixed(2)}'),
                      Text('Keliling Alas : ${_keliling!.toStringAsFixed(2)}'),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
