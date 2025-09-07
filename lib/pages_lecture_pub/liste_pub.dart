import 'package:flutter/material.dart';


class ListePub extends StatelessWidget {
  const ListePub({super.key});

  @override
  Widget build(BuildContext context) {
    // Liste de publicités (on pourrait récupérer ces données depuis une API ou une base de données)
    final List<Publicite> publicites = [
      Publicite(
        entreprise: "Apple",
        prix: 0.50,
        type: "Vidéo",
        description: "Publicité vidéo Apple sur les nouveaux MacBook.",
      ),
      Publicite(
        entreprise: "Nike",
        prix: 0.30,
        type: "Image",
        description: "Publicité image pour les nouvelles baskets Air Max.",
      ),
      Publicite(
        entreprise: "Coca-Cola",
        prix: 0.20,
        type: "Vidéo",
        description: "Publicité vidéo Coca-Cola pour l'été.",
      ),
      Publicite(
        entreprise: "Samsung",
        prix: 0.40,
        type: "Image",
        description: "Publicité image Samsung Galaxy S21.",
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Publicités Payantes'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: publicites.length,
          itemBuilder: (context, index) {
            return PubliciteCard(publicite: publicites[index]);
          },
        ),
      ),
    );
  }
}

class Publicite {
  final String entreprise;
  final double prix;
  final String type;
  final String description;

  Publicite({
    required this.entreprise,
    required this.prix,
    required this.type,
    required this.description,
  });
}

class PubliciteCard extends StatelessWidget {
  final Publicite publicite;

  const PubliciteCard({super.key, required this.publicite});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              publicite.entreprise,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              publicite.description,
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Type : ${publicite.type}",
                  style: const TextStyle(fontSize: 14),
                ),
                Text(
                  "Prix : \$${publicite.prix.toStringAsFixed(2)}",
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // Ajouter la logique ici pour "regarder" la publicité (peut-être ouvrir une vidéo ou une image)
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: const Text("Regarder la publicité"),
                      content: Text("Vous regardez la publicité de ${publicite.entreprise}."),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text("Fermer"),
                        ),
                      ],
                    );
                  },
                );
              },
              child: const Text('Regarder la pub'),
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
}
