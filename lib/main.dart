import 'package:flutter/material.dart';

void main() {
  runApp(const KalkulatorApp());
}

class KalkulatorApp extends StatelessWidget {
  const KalkulatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      debugShowCheckedModeBanner: false,
      home: const KalkulatorPage(),
    );
  }
}

class KalkulatorPage extends StatelessWidget {
  const KalkulatorPage({super.key});

  bool _isTombolUtama(String label) {
    return label == "=" ||
        label == '÷' ||
        label == '×' ||
        label == '−' ||
        label == '+';
  }

  Widget _buatBarisTombol(BuildContext context, List<String> labels) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          for (int i = 0; i < labels.length; i++) ...[
            if (i > 0) const SizedBox(width: 8),
            Expanded(
              flex: labels[i] == '0' ? 2 : 1,
              child: SizedBox(
                height: 64,
                child: TombolKalkulator(label: labels[i], onPressed: () {}),
              ),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kalkulator")),
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(16),
              child: const Text(
                "0",
                style: TextStyle(fontSize: 48, fontWeight: FontWeight.w500),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
            child: Column(
              children: [
                _buatBarisTombol(['C', '⌫', '%', '÷']),
                _buatBarisTombol(['7', '8', '9', '×']),
                _buatBarisTombol(['4', '5', '6', '−']),
                _buatBarisTombol(['1', '2', '3', '+']),
                _buatBarisTombol(['0', '.', '=']),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TombolKalkulator extends StatelessWidget {
  const TombolKalkulator({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton.tonal(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
      ),
    );
  }
}
