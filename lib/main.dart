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

class KalkulatorPage extends StatefulWidget {
  const KalkulatorPage({super.key});

  @override
  State<KalkulatorPage> createState() => _KalkulatorPageState();
}

class _KalkulatorPageState extends State<KalkulatorPage> {
  String _tampilan = '0';
  String _ekspresi = '';
  double? _angkaPertama;
  String? _operator;
  bool _resetInput = false;

  bool _isTombolUtama(String label) {
    return label == "=" ||
        label == '÷' ||
        label == '×' ||
        label == '−' ||
        label == '+';
  }

  void _reset() {
    _tampilan = '0';
    _angkaPertama = null;
    _operator = null;
    _resetInput = false;
    _ekspresi = '';
  }

  double? _hitung(double a, double b, String op) {
    switch (op) {
      case '+':
        return a + b;
      case '−':
        return a - b;
      case '×':
        return a * b;
      case '÷':
        if (b == 0) return null;
        return a / b;
      default:
        return null;
    }
  }

  String _formatAngka(double nilai) {
    if (nilai.isNaN || nilai.isInfinite) return 'Error';
    final double dibulatkan = double.parse(nilai.toStringAsPrecision(12));
    if (dibulatkan == 0) return '0';
    if (dibulatkan == dibulatkan.truncateToDouble() &&
        dibulatkan.abs() < 1e15) {
      return dibulatkan.toInt().toString();
    }
    return dibulatkan.toString();
  }

  void _tekanTombol(String label) {
    setState(() {
      if (label == 'C') {
        _reset();
        return;
      }

      if (label == '⌫') {
        if (_tampilan == 'Error') {
          _reset();
          return;
        }
        if (_resetInput && _operator != null) return;
        if (_tampilan.length <= 1 ||
            (_tampilan.length == 2 && _tampilan.startsWith('-'))) {
          _tampilan = '0';
        } else {
          _tampilan = _tampilan.substring(0, _tampilan.length - 1);
        }
        _resetInput = false;
        return;
      }

      if (label == '%') {
        if (_tampilan == 'Error') return;
        final double? nilai = double.tryParse(_tampilan);
        if (nilai == null) return;
        _tampilan = _formatAngka(nilai / 100);
        return;
      }

      if (label == '+' || label == '−' || label == '×' || label == '÷') {
        if (_tampilan == 'Error') return;
        final double? nilaiSekarang = double.tryParse(_tampilan);
        if (nilaiSekarang == null) return;

        if (_angkaPertama != null && _operator != null && !_resetInput) {
          final double? hasil = _hitung(
            _angkaPertama!,
            nilaiSekarang,
            _operator!,
          );
          if (hasil == null) {
            _reset();
            _tampilan = 'Error';
            return;
          }
          _angkaPertama = hasil;
          _tampilan = _formatAngka(hasil);
        } else {
          _angkaPertama = nilaiSekarang;
        }

        _operator = label;
        _ekspresi = '${_formatAngka(_angkaPertama!)} $_operator';
        _resetInput = true;
        return;
      }

      if (label == '=') {
        if (_tampilan == 'Error' ||
            _angkaPertama == null ||
            _operator == null) {
          return;
        }
        final double? angkaKedua = double.tryParse(_tampilan);
        if (angkaKedua == null) return;

        final double? hasil = _hitung(_angkaPertama!, angkaKedua, _operator!);
        if (hasil == null) {
          _reset();
          _tampilan = 'Error';
        } else {
          _ekspresi ='${_formatAngka(_angkaPertama!)} $_operator ${_formatAngka(angkaKedua)} =';
          _tampilan = _formatAngka(hasil);
          _angkaPertama = null;
          _operator = null;
          _resetInput = true;
        }
        return;
      }

      if (label == '.') {
        if (_tampilan == 'Error') _reset();
        if (_resetInput && _operator == null) {_ekspresi = '';}
        if (_resetInput) {
          _tampilan = '0.';
          _resetInput = false;
        } else if (!_tampilan.contains('.')) {
          _tampilan += '.';
        }
        return;
      }

      // Tombol angka 0-9
      if (_tampilan == 'Error') _reset();
      if (_resetInput || _tampilan == '0') {
        if (_resetInput && _operator == null) {
          _ekspresi = '';
        }
        _tampilan = label;
        _resetInput = false;
      } else {
        _tampilan += label;
      }
    });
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
                child: TombolKalkulator(
                  label: labels[i],
                  onPressed: () => _tekanTombol(labels[i]),
                ),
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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (_ekspresi.isNotEmpty)
                    Text(
                      _ekspresi,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.black54,
                        ),
                     ),
                  if (_ekspresi.isNotEmpty) const SizedBox(height: 4),
                  Text (
                    _tampilan,
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
            child: Column(
              children: [
                _buatBarisTombol(context, ['C', '⌫', '%', '÷']),
                _buatBarisTombol(context, ['7', '8', '9', '×']),
                _buatBarisTombol(context, ['4', '5', '6', '−']),
                _buatBarisTombol(context, ['1', '2', '3', '+']),
                _buatBarisTombol(context, ['0', '.', '=']),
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
