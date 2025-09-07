import 'package:flutter/material.dart';
import 'dart:math';

class GenererCodeOtp extends StatelessWidget {
  final Map<String, String> conducteurData;
  final String prix;

  GenererCodeOtp({
    required this.conducteurData,
    required this.prix,
  });

  final String code = Random().nextInt(999999).toString().padLeft(6, '0'); // ex: 083215

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Paiement réussi"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Icon(Icons.check_circle, size: 80, color: Colors.green),
            SizedBox(height: 20),
            Text(
              "Paiement effectué avec succès !",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text("💰 Prix payé : $prix FCFA"),
            SizedBox(height: 10),
            Text("🆔 Conducteur : ${conducteurData["id"]}"),
            Text("📍 Destination : ${conducteurData["destination"]}"),
            SizedBox(height: 30),
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Text("Code à présenter au conducteur", style: TextStyle(color: Colors.white70)),
                  SizedBox(height: 10),
                  Text(code, style: TextStyle(fontSize: 32, color: Colors.white, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}