import 'package:flutter/material.dart';

void main() {
  runApp(const KalkulatorApp());
}

class KalkulatorApp extends StatelessWidget {
  const KalkulatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator', // judul
      debugShowCheckedModeBanner: false, // menghilangakan tulisan debug
      home:
          const KalkulatorPage(), // menentukan halaman pertama yang ditampilkan
    );
  }
}
