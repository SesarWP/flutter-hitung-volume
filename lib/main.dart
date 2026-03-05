import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator Volume',
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int bangun = 0;
  TextEditingController sisiController = TextEditingController();
  TextEditingController tinggiController = TextEditingController();
  String hasil = '';

  void hitung() {
    double? sisi = double.tryParse(sisiController.text);
    double? tinggi = double.tryParse(tinggiController.text);

    if (sisi == null) {
      setState(() {
        hasil = "Masukkan angka yang valid!";
      });
      return;
    }

    if (bangun != 0 && tinggi == null) {
      setState(() {
        hasil = "Masukkan tinggi yang valid!";
      });
      return;
    }

    double volume = 0;

    if (bangun == 0) {
      volume = sisi * sisi * sisi;
    }

    if (bangun == 1) {
      volume = pi * sisi * sisi * tinggi!;
    }

    if (bangun == 2) {
      volume = (1 / 3) * pi * sisi * sisi * tinggi!;
    }

    setState(() {
      hasil = "Volume = ${volume.toStringAsFixed(2)} cm³";
    });
  }

  Widget tabButton(String label, int index) {
    bool aktif = bangun == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            bangun = index;
            hasil = '';
            sisiController.clear();
            tinggiController.clear();
          });
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12),
          margin: EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: aktif ? Colors.blue : Colors.grey[300],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: aktif ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget inputField(String label, TextEditingController controller) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Kalkulator Volume"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            Row(
              children: [
                tabButton("Kubus", 0),
                tabButton("Tabung", 1),
                tabButton("Kerucut", 2),
              ],
            ),

            SizedBox(height: 20),

            if (bangun == 0)
              inputField("Sisi (s)", sisiController),

            if (bangun == 1)
              inputField("Jari-jari (r)", sisiController),

            if (bangun == 2)
              inputField("Jari-jari (r)", sisiController),

            if (bangun != 0)
              inputField("Tinggi (t)", tinggiController),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: hitung,
              child: Text("Hitung"),
            ),

            SizedBox(height: 20),

            Text(
              hasil,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

          ],
        ),
      ),
    );
  }
}