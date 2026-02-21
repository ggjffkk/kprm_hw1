import 'package:flutter/material.dart';

void main() => runApp(FuelCalculatorApp());

class FuelCalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Калькулятор палива',
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: FuelCalculatorScreen(),
    );
  }
}

class FuelCalculatorScreen extends StatefulWidget {
  @override
  _FuelCalculatorScreenState createState() => _FuelCalculatorScreenState();
}

class _FuelCalculatorScreenState extends State<FuelCalculatorScreen> {
  final hpController = TextEditingController(text: "1.4");
  final cpController = TextEditingController(text: "70.5");
  final spController = TextEditingController(text: "1.7");
  final npController = TextEditingController(text: "0.8");
  final opController = TextEditingController(text: "1.9");
  final wpController = TextEditingController(text: "7.0");
  final apController = TextEditingController(text: "16.7");

  String result = "";

  void calculate() {
    double Hp = double.tryParse(hpController.text) ?? 0;
    double Cp = double.tryParse(cpController.text) ?? 0;
    double Sp = double.tryParse(spController.text) ?? 0;
    double Np = double.tryParse(npController.text) ?? 0;
    double Op = double.tryParse(opController.text) ?? 0;
    double Wp = double.tryParse(wpController.text) ?? 0;
    double Ap = double.tryParse(apController.text) ?? 0;

    double sum = Hp + Cp + Sp + Np + Op + Wp + Ap;
    if ((sum - 100).abs() > 0.01) {
      setState(() {
        result = "X - ПОМИЛКА: сума компонентів ≠ 100%";
      });
      return;
    }

    double K_rs = 100 / (100 - Wp);
    double K_rg = 100 / (100 - Wp - Ap);

    double Hc = Hp * K_rs;
    double Cc = Cp * K_rs;
    double Sc = Sp * K_rs;
    double Nc = Np * K_rs;
    double Oc = Op * K_rs;
    double Ac = Ap * K_rs;

    double Hg = Hp * K_rg;
    double Cg = Cp * K_rg;
    double Sg = Sp * K_rg;
    double Ng = Np * K_rg;
    double Og = Op * K_rg;

    double Qr_kJ = 339 * Cp + 1030 * Hp - 108.8 * (Op - Sp) - 25 * Wp;
    double Qr = Qr_kJ / 1000;
    double Qd = (Qr + 0.025 * Wp) * 100 / (100 - Wp);
    double Qdaf = (Qr + 0.025 * Wp) * 100 / (100 - Wp - Ap);

    setState(() {
      result = "";
    });

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text("Результати розрахунку", style: TextStyle(color: Colors.orange)),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                color: Colors.orange[50],
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Коефіцієнти переходу:", style: TextStyle(fontWeight: FontWeight.bold)),
                      Text("Kрс = ${K_rs.toStringAsFixed(2)}"),
                      Text("Kрг = ${K_rg.toStringAsFixed(2)}"),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              Card(
                color: Colors.green[50],
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Склад сухої маси:", style: TextStyle(fontWeight: FontWeight.bold)),
                      Text("Hc = ${Hc.toStringAsFixed(2)}%"),
                      Text("Cc = ${Cc.toStringAsFixed(2)}%"),
                      Text("Sc = ${Sc.toStringAsFixed(2)}%"),
                      Text("Nc = ${Nc.toStringAsFixed(3)}%"),
                      Text("Oc = ${Oc.toStringAsFixed(2)}%"),
                      Text("Ac = ${Ac.toStringAsFixed(2)}%"),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              Card(
                color: Colors.red[50],
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Склад горючої маси:", style: TextStyle(fontWeight: FontWeight.bold)),
                      Text("Hg = ${Hg.toStringAsFixed(2)}%"),
                      Text("Cg = ${Cg.toStringAsFixed(2)}%"),
                      Text("Sg = ${Sg.toStringAsFixed(2)}%"),
                      Text("Ng = ${Ng.toStringAsFixed(3)}%"),
                      Text("Og = ${Og.toStringAsFixed(2)}%"),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              Card(
                color: Colors.blue[50],
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Нижча теплота згоряння:", style: TextStyle(fontWeight: FontWeight.bold)),
                      Text("Qr = ${Qr.toStringAsFixed(3)} МДж/кг"),
                      Text("Qd = ${Qd.toStringAsFixed(2)} МДж/кг"),
                      Text("Qdaf = ${Qdaf.toStringAsFixed(2)} МДж/кг"),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: Text("Закрити"))
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Калькулятор палива")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            buildTextField(hpController, "HP, %"),
            buildTextField(cpController, "CP, %"),
            buildTextField(spController, "SP, %"),
            buildTextField(npController, "NP, %"),
            buildTextField(opController, "OP, %"),
            buildTextField(wpController, "WP, %"),
            buildTextField(apController, "AP, %"),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: calculate,
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                backgroundColor: Colors.orange,
              ),
              child: Text("Обчислити", style: TextStyle(fontSize: 18)),
            ),
            SizedBox(height: 20),
            if (result.isNotEmpty) Text(result, style: TextStyle(fontSize: 16, color: Colors.red)),
          ],
        ),
      ),
    );
  }

  Widget buildTextField(TextEditingController controller, String label) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
        keyboardType: TextInputType.numberWithOptions(decimal: true),
      ),
    );
  }
}
