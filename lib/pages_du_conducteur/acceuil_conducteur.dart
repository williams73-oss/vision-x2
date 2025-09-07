import 'package:flutter/material.dart';
import 'package:vision_x/pages_du_conducteur/liste_personne_interresse.dart';

class AcceuilConducteur extends StatefulWidget {
  @override
  AcceuilConducteurState createState() => AcceuilConducteurState();
}

class AcceuilConducteurState extends State<AcceuilConducteur> {
  final TextEditingController destinationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Planifier une mission"),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Champ de recherche pour la destination
            TextField(
              controller: destinationController,
              decoration: InputDecoration(
                hintText: "Où voulez-vous aller ?",
                prefixIcon: Icon(Icons.search),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            SizedBox(height: 20),

            // Placeholder pour la carte
            Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Icon(Icons.map, size: 100, color: Colors.grey[600]),
              ),
            ),

            Spacer(),

            // Bouton pour continuer
            ElevatedButton(
              onPressed: () {
                if (destinationController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Veuillez entrer une destination")),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ListePersonneInterresse(),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                backgroundColor: Colors.green,
              ),
              child: Text("Rechercher des missions"),
            ),
          ],
        ),
      ),
    );
  }
}
