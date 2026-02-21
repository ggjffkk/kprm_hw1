import 'package:flutter/material.dart';

void main() => runApp(MazutApp());

class MazutApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Калькулятор мазуту',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: MazutScreen(),
    );
  }
}

class MazutScreen extends StatefulWidget {
  @override
  _MazutScreenState createState() => _MazutScreenState();
}

class _MazutScreenState extends State<MazutScreen> {

  // значення за замовчуванням з твого варіанту
  final cg = TextEditingController(text: "92.40");
  final hg = TextEditingController(text: "1.83");
  final og = TextEditingController(text: "2.49");
  final sg = TextEditingController(text: "2.23");
  final qdaf = TextEditingController(text: "33.18");
  final wr = TextEditingController(text: "7.0");
  final ad = TextEditingController(text: "16.7");
  final vg = TextEditingController(text: "300");

  String result = "";

  void calculate() {

    double Cg = double.tryParse(cg.text) ?? 0;
    double Hg = double.tryParse(hg.text) ?? 0;
    double Og = double.tryParse(og.text) ?? 0;
    double Sg = double.tryParse(sg.text) ?? 0;
    double Qdaf = double.tryParse(qdaf.text) ?? 0;
    double Wr = double.tryParse(wr.text) ?? 0;
    double Ad = double.tryParse(ad.text) ?? 0;
    double Vg = double.tryParse(vg.text) ?? 0;

    if (Wr + Ad >= 100) {
      setState(() => result = "Помилка: W + A ≥ 100%");
      return;
    }

    double K = (100 - Wr - Ad) / 100;

    double Cr = Cg * K;
    double Hr = Hg * K;
    double Or = Og * K;
    double Sr = Sg * K;
    double Vr = Vg * K;

    double Qr = Qdaf * K - 0.025 * Wr;

    setState(() {
      result = """
Склад робочої маси мазуту:

Cr = ${Cr.toStringAsFixed(2)} %
Hr = ${Hr.toStringAsFixed(2)} %
Or = ${Or.toStringAsFixed(2)} %
Sr = ${Sr.toStringAsFixed(2)} %
Vr = ${Vr.toStringAsFixed(1)} мг/кг
Ar = 0 %

Нижча теплота згоряння:
Qr = ${Qr.toStringAsFixed(2)} МДж/кг
""";
    });
  }

  Widget field(TextEditingController c, String label) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: c,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
        keyboardType: TextInputType.numberWithOptions(decimal: true),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Калькулятор мазуту")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            field(cg, "Вуглець Cg %"),
            field(hg, "Водень Hg %"),
            field(og, "Кисень Og %"),
            field(sg, "Сірка Sg %"),
            field(qdaf, "Qi daf МДж/кг"),
            field(wr, "Вологість Wr %"),
            field(ad, "Зольність Ad %"),
            field(vg, "Ванадій V мг/кг"),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: calculate,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              child: Text("Обчислити", style: TextStyle(fontSize: 18)),
            ),

            SizedBox(height: 20),

            Text(result, style: TextStyle(fontSize: 16)),

          ],
        ),
      ),
    );
  }
}
