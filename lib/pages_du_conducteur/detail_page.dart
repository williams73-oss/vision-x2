import 'package:flutter/material.dart';
import 'package:vision_x/pages_du_conducteur/confirmation_code_page.dart';
class DetailPage extends StatelessWidget {
  final Map<String, String> data;
  final String type;

  DetailPage({required this.data, required this.type});

  final TextEditingController priceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Détails de la mission"),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Carte (placeholder)
            Container(
              height: 180,
              width: double.infinity,
              color: Colors.grey[300],
              alignment: Alignment.center,
              child: Text(
                "🗺️ Carte (à intégrer plus tard)",
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
            ),
            SizedBox(height: 20),
            // Informations
            Text("🆔 ID: ${data["id"]}", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text("📍 Destination: ${data["destination"]}", style: TextStyle(fontSize: 16)),
            Text("📏 Distance: ${data["distance"]}", style: TextStyle(fontSize: 16)),
            if (type == 'colis') ...[
              SizedBox(height: 8),
              Text("📦 Type de colis: ${data["type"]}"),
              Text("🧮 Quantité: ${data["nbr"]}"),
              Text("⚖️ Poids: ${data["poids"]}"),
            ],
            SizedBox(height: 20),
            // Proposer un prix
            TextField(
              controller: priceController,
              decoration: InputDecoration(
                labelText: "Proposer un prix (en FCFA)",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            Spacer(),
            ElevatedButton(
  onPressed: () {
    final String prix = priceController.text;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ConfirmationCodePage(
          data: data,
          type: type,
          prix: prix,
        ),
      ),
    );
  },
  child: Text("Accepter la mission"),
  style: ElevatedButton.styleFrom(
    minimumSize: Size(double.infinity, 50),
    backgroundColor: Colors.green,
  ),
),
          ],
        ),
      ),
    );
  }
}