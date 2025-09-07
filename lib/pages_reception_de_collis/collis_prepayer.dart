import 'package:flutter/material.dart';

class CollisPrepayer extends StatelessWidget {
  const CollisPrepayer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Informations du colis', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Le colis a déjà été payé.",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Vous pouvez maintenant procéder à l'expédition.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            // Affichez ici les informations détaillées sur l'expéditeur et le colis
            Text(
              "Détails de l'expéditeur :",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            _buildDetailRow(label: "Nom de l'expéditeur", value: "John Doe"),
            _buildDetailRow(label: "Adresse", value: "123 Rue de la Paix, Paris"),
            _buildDetailRow(label: "Téléphone", value: "+33 1 23 45 67 89"),
            SizedBox(height: 20),
            Text(
              "Informations sur le colis :",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            _buildDetailRow(label: "Nom du colis", value: "Ordinateur portable"),
            _buildDetailRow(label: "Poids", value: "2.5 kg"),
            _buildDetailRow(label: "Mode de livraison", value: "Express"),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                // Ajouter une logique pour confirmer l'expédition ou procéder à une autre étape
                Navigator.pop(context); // Retour à la page précédente
              },
              child: Text('Confirmer l\'expédition'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget pour afficher une ligne de détail
  Widget _buildDetailRow({required String label, required String value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        Text(
          value,
          style: TextStyle(fontSize: 14),
        ),
      ],
    );
  }
}
