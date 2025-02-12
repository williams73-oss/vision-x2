import 'package:flutter/material.dart';
import 'package:vision_x/pages_du_passager/payement_methode.dart';

class ListeDeConducteur extends StatefulWidget {
  @override
  State<ListeDeConducteur> createState() {
    return ListeDeConducteurState();
  }
}

class ListeDeConducteurState extends State<ListeDeConducteur> {
  bool showPersonnes = false;

  final List<Map<String, String>> personnes = [
    {"id": "XXX", "distance": "1KM", "prix": "500FCF", "destination": "Destination A", "icon": "👥"},
    {"id": "YYY", "distance": "2KM", "prix": "700FCF", "destination": "Destination B", "icon": "🚶‍♂️"},
    {"id": "ZZZ", "distance": "3KM", "prix": "900FCF", "destination": "Destination C", "icon": "🚶‍♀️"},
    {"id": "AAA", "distance": "4KM", "prix": "1200FCF", "destination": "Destination D", "icon": "🚶‍♂️"},
    {"id": "BBB", "distance": "5KM", "prix": "1500FCF", "destination": "Destination E", "icon": "👥"},
    {"id": "CCC", "distance": "6KM", "prix": "1800FCF", "destination": "Destination F", "icon": "🚶‍♀️"},
    {"id": "DDD", "distance": "7KM", "prix": "2000FCF", "destination": "Destination G", "icon": "🚶‍♂️"},
    {"id": "EEE", "distance": "8KM", "prix": "2200FCF", "destination": "Destination H", "icon": "🚶‍♀️"},
    {"id": "FFF", "distance": "9KM", "prix": "2500FCF", "destination": "Destination I", "icon": "👥"},
    {"id": "GGG", "distance": "10KM", "prix": "2700FCF", "destination": "Destination J", "icon": "🚶‍♂️"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Service de Transport", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.people, color: Colors.white),
                    title: Text(
                      "📍 Liste des personnes partageant votre route",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    trailing: IconButton(
                      icon: Icon(showPersonnes ? Icons.expand_less : Icons.expand_more, color: Colors.white),
                      onPressed: () => setState(() => showPersonnes = !showPersonnes),
                    ),
                  ),
                  if (showPersonnes)
                    Column(
                      children: personnes.map((personne) {
                        return Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          child: ListTile(
                            leading: Text(personne["icon"]!, style: TextStyle(fontSize: 24)),
                            title: Text("ID: ${personne["id"]} - ${personne["distance"]}"),
                            subtitle: Text("Destination: ${personne["destination"]}\nPrix: ${personne["prix"]}"),
                            onTap: () {
                              // Lorsque l'utilisateur clique sur une personne, on passe ses informations à la page de paiement
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PayementMethode(
                                    personId: personne["id"]!,  // Accède à l'ID de la personne
                                    montant: personne["prix"]!,  // Accède au prix de la personne
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      }).toList(),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
