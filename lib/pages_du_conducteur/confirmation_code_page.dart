import 'package:flutter/material.dart';
import 'package:vision_x/pages_du_conducteur/trajet_en_cours_page.dart';
class ConfirmationCodePage extends StatefulWidget {
  final Map<String, String> data;
  final String type;
  final String prix;

  ConfirmationCodePage({
    required this.data,
    required this.type,
    required this.prix,
  });

  @override
  _ConfirmationCodePageState createState() => _ConfirmationCodePageState();
}

class _ConfirmationCodePageState extends State<ConfirmationCodePage> {
  final TextEditingController codeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Confirmation de la mission"),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Entrez le code de confirmation reçu de l'utilisateur :",
                style: TextStyle(fontSize: 16)),
            SizedBox(height: 12),
            TextField(
              controller: codeController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Code de confirmation",
                border: OutlineInputBorder(),
              ),
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                // Vérification fictive du code
                if (codeController.text.length == 4) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                 builder: (_) => TrajetEnCoursPage(
                                    missionData: {
                                   ...widget.data,
                                  "type": widget.type,
                                "prix": widget.prix,
    },
  ),
),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Code invalide. Essayez encore.")),
                  );
                }
              },
              child: Text("Démarrer la mission"),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                backgroundColor: Colors.green,
              ),
            )
          ],
        ),
      ),
    );
  }
}