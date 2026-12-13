import 'package:flutter/material.dart';

void main() {
  runApp(const KalkulatorApp());
}

class KalkulatorApp extends StatelessWidget {
  const KalkulatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(useMaterial3: true),
      debugShowCheckedModeBanner: false,
      home: const HalamanInfoKalkulator(),
    );
  }
}

// class KalkulatorPage extends StatelessWidget {
//   const KalkulatorPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Kalkulator")),
//       body: const Center(child: Text("Kerangka halaman done")),
//     );
//   }
// }

class HalamanInfoKalkulator extends StatelessWidget {
  const HalamanInfoKalkulator({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Info")),
      body: const Center(child: Text("Versi 1.0")),
    );
  }
}
