import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorBMI());
}

class CalculatorBMI extends StatelessWidget {
  const CalculatorBMI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator BMI',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        scaffoldBackgroundColor: const Color.fromARGB(255, 255, 255, 255),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      home: const BMIScreen(),
    );
  }
}

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  final _berat = TextEditingController();
  final _tinggi = TextEditingController();

  double? _hasil;
  String? _kategori;
  String _gender = "Laki-laki";

  void _hitungBMI() {
    final double weight = double.tryParse(_berat.text) ?? 0;
    final double height = double.tryParse(_tinggi.text) ?? 0;

    setState(() {
      if (weight > 0 && height > 0) {
        final double heightInM = height / 100;
        final bmi = weight / (heightInM * heightInM);
        _hasil = bmi;

        // MENURUT WHO BMI PEREMPUAN DAN LAKI2 TIDAK BERBEDA
        if (_gender == "Laki-laki") {
          if (bmi < 18.5) {
            _kategori = "Kurus";
          } else if (bmi < 24.9) {
            _kategori = "Ideal";
          } else if (bmi < 29.9) {
            _kategori = "Gemuk";
          } else {
            _kategori = "Obesitas";
          }
        } else {
          // MENURUT WHO BMI PEREMPUAN DAN LAKI2 TIDAK BERBEDA
          if (bmi < 18.5) {
            _kategori = "Kurus";
          } else if (bmi < 24.9) {
            _kategori = "Ideal";
          } else if (bmi < 29.9) {
            _kategori = "Gemuk";
          } else {
            _kategori = "Obesitas";
          }
        }
      } else {
        _hasil = null;
        _kategori = "Masukkan data yang valid";
      }
    });
  }

  void _reset() {
    setState(() {
      _berat.clear();
      _tinggi.clear();
      _hasil = null;
      _kategori = null;
      _gender = "Laki-laki";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulator BMI'),
        backgroundColor: const Color(0xFF6EA8FF),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            const Text(
              'Masukkan Data Anda',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3A6EA5),
              ),
            ),
            const SizedBox(height: 20),

            // Jenis Kelamin
            const Text("Pilih Jenis Kelamin", style: TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            DropdownButton<String>(
              value: _gender,
              items: const [
                DropdownMenuItem(value: "Laki-laki", child: Text("Laki-laki")),
                DropdownMenuItem(value: "Perempuan", child: Text("Perempuan")),
              ],
              onChanged: (value) {
                setState(() {
                  _gender = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            // Input Berat
            TextField(
              controller: _berat,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Berat Badan (kg)',
                icon: Icon(Icons.monitor_weight, color: Color(0xFF3A6EA5)),
              ),
            ),

            const SizedBox(height: 15),

            // Input Tinggi
            TextField(
              controller: _tinggi,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Tinggi Badan (cm)',
                icon: Icon(Icons.height, color: Color(0xFF3A6EA5)),
              ),
            ),

            const SizedBox(height: 25),

            // Tombol Hitung
            ElevatedButton.icon(
              onPressed: _hitungBMI,
              icon: const Icon(Icons.calculate),
              label: const Text('Hitung BMI'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6EA8FF),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Tombol Reset
            ElevatedButton.icon(
              onPressed: _reset,
              icon: const Icon(Icons.refresh),
              label: const Text('Reset'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Card(
              color: Colors.lightBlueAccent,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    Text(
                      _hasil != null ? _hasil!.toStringAsFixed(1) : '--',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _kategori ?? '---',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
