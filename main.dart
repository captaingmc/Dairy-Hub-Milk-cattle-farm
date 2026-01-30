import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(DairyHubApp());
}

class DairyHubApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dairy Hub Milk Tracker',
      home: MilkEntryScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MilkEntryScreen extends StatefulWidget {
  @override
  _MilkEntryScreenState createState() => _MilkEntryScreenState();
}

class _MilkEntryScreenState extends State<MilkEntryScreen> {
  final int maundKg = 40;

  final morningMaund = TextEditingController();
  final morningKg = TextEditingController();
  final eveningMaund = TextEditingController();
  final eveningKg = TextEditingController();

  double morningTotal = 0;
  double eveningTotal = 0;
  double combinedTotal = 0;
  double overallTotalKg = 0;

  void calculate() {
    double mM = double.tryParse(morningMaund.text) ?? 0;
    double mK = double.tryParse(morningKg.text) ?? 0;
    double eM = double.tryParse(eveningMaund.text) ?? 0;
    double eK = double.tryParse(eveningKg.text) ?? 0;

    morningTotal = (mM * maundKg) + mK;
    eveningTotal = (eM * maundKg) + eK;

    combinedTotal = morningTotal + eveningTotal;
    overallTotalKg += combinedTotal;

    setState(() {});
  }

  String maundKgFormat(double kg) {
    int maund = (kg ~/ maundKg);
    int remKg = (kg % maundKg).round();
    return "$maund Maund $remKg kg";
  }

  void sendWhatsApp() async {
    String msg = """
🐄 Dairy Hub Cattle Farm
Bismillah-ir-Rahman-ir-Raheem

Shift A — Morning
Today: ${maundKgFormat(morningTotal)} = ${morningTotal.round()} kg

Shift B — Evening
Today: ${maundKgFormat(eveningTotal)} = ${eveningTotal.round()} kg

Combined Today Total:
${maundKgFormat(combinedTotal)} = ${combinedTotal.round()} kg

Overall Grand Total:
${maundKgFormat(overallTotalKg)} = ${overallTotalKg.round()} kg

JazakAllah
""";

    String url = "https://wa.me/923132130964?text=${Uri.encodeComponent(msg)}";
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dairy Hub Milk Tracker")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: ListView(
          children: [
            Text("Morning Shift"),
            TextField(controller: morningMaund, decoration: InputDecoration(labelText: "Maund")),
            TextField(controller: morningKg, decoration: InputDecoration(labelText: "KG")),

            SizedBox(height: 10),
            Text("Evening Shift"),
            TextField(controller: eveningMaund, decoration: InputDecoration(labelText: "Maund")),
            TextField(controller: eveningKg, decoration: InputDecoration(labelText: "KG")),

            SizedBox(height: 20),
            ElevatedButton(onPressed: calculate, child: Text("Save & Calculate")),

            SizedBox(height: 20),
            Text("Morning Total: ${maundKgFormat(morningTotal)}"),
            Text("Evening Total: ${maundKgFormat(eveningTotal)}"),
            Text("Combined Total: ${maundKgFormat(combinedTotal)}"),
            Text("Overall Total: ${maundKgFormat(overallTotalKg)}"),

            SizedBox(height: 20),
            ElevatedButton(onPressed: sendWhatsApp, child: Text("Send WhatsApp Report"))
          ],
        ),
      ),
    );
  }
}