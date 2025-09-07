
import 'package:flutter/material.dart';
import 'package:vision_x/pages_du_passager/generer_code_otp.dart';

class AcceuilPayement extends StatefulWidget {
  final String personId;
  final String montant;
  final String operateur;

  const AcceuilPayement({
    Key? key,
    required this.personId,
    required this.montant,
    required this.operateur,
  }) : super(key: key);

  @override
  AcceuilPayementState createState() => AcceuilPayementState();
}

class AcceuilPayementState extends State<AcceuilPayement> {
  final TextEditingController passwordController = TextEditingController();

  void validerPaiement() {
    // Naviguer vers la page de génération du code OTP
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => GenererCodeOtp(
          conducteurData: {
            "id": widget.personId,
            "operateur": widget.operateur,
          },
          prix: widget.montant,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Code de paiement"),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text("Entrez votre mot de passe de paiement pour confirmer :"),
            SizedBox(height: 20),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Mot de passe",
                border: OutlineInputBorder(),
              ),
            ),
            Spacer(),
            ElevatedButton(
              onPressed: validerPaiement,
              child: Text("Valider le paiement"),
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