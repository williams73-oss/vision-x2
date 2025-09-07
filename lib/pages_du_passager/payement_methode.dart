import 'package:flutter/material.dart';
import 'package:vision_x/pages_du_passager/acceuil_payement.dart';

class PayementMethode extends StatefulWidget {
  final String personId;
  final String montant;

  PayementMethode({required this.personId, required this.montant});

  @override
  _PayementMethodeState createState() => _PayementMethodeState();
}

class _PayementMethodeState extends State<PayementMethode> {
  String? selectedOperator;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Paiement",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // Montant
            Text(
              "MONTANT : ${widget.montant}",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            // Sélection de l'opérateur réseau
            Text(
              "OPÉRATEUR RÉSEAU",
              style: TextStyle(fontSize: 18, color: Colors.black54),
            ),
            SizedBox(height: 10),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: EdgeInsets.symmetric(horizontal: 10),
                ),
                value: selectedOperator,
                hint: Text(
                  "Sélectionnez un opérateur",
                  style: TextStyle(color: Colors.grey[600]),
                ),
                items: <String>['ORANGE', 'MOOV', 'TELECEL']
                    .map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    selectedOperator = newValue;
                  });
                },
              ),
            ),
            SizedBox(height: 20),

            // Référence de la personne choisie
            Text(
              "Référence de la personne choisie : ${widget.personId}",
              style: TextStyle(fontSize: 18, color: Colors.black54),
            ),
            SizedBox(height: 20),

            // Bouton de validation
            Center(
              child: ElevatedButton(
                onPressed: selectedOperator == null
                    ? null
                    : () {
                        // Rediriger vers une page de confirmation après validation
                            Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => AcceuilPayement(
      personId: widget.personId,
      montant: widget.montant,
      operateur: selectedOperator!,
    ),
  ),
);
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 5,
                ),
                child: Text(
                  "VALIDER",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

