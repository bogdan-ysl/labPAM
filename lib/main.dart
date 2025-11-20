import 'package:flutter/material.dart';

void main() {
  runApp(CalorieApp());
}

class CalorieApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CalorieHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalorieHomePage extends StatefulWidget {
  @override
  _CalorieHomePageState createState() => _CalorieHomePageState();
}

class _CalorieHomePageState extends State<CalorieHomePage> {
  final TextEditingController _alimentController = TextEditingController();
  final TextEditingController _caloriiController = TextEditingController();

  List<Map<String, dynamic>> _alimente = [];
  int _totalCalorii = 0;

  void _adaugaAliment() {
    String aliment = _alimentController.text.trim();
    int? calorii = int.tryParse(_caloriiController.text.trim());

    if (aliment.isNotEmpty && calorii != null) {
      setState(() {
        _alimente.add({'aliment': aliment, 'calorii': calorii});
        _totalCalorii += calorii;
      });
      _alimentController.clear();
      _caloriiController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculator Calorii"),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _alimentController,
              decoration: InputDecoration(labelText: "Aliment"),
            ),
            TextField(
              controller: _caloriiController,
              decoration: InputDecoration(labelText: "Calorii per aliment"),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: _adaugaAliment,
              child: Text("Adaugă"),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _alimente.length,
                itemBuilder: (context, index) {
                  final item = _alimente[index];
                  return ListTile(
                    title: Text(item['aliment']),
                    trailing: Text("${item['calorii']} kcal"),
                  );
                },
              ),
            ),
            Text(
              "Total: $_totalCalorii kcal",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}