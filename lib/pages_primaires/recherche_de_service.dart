import 'package:flutter/material.dart';
import 'package:vision_x/pages_du_conducteur/liste_personne_interresse.dart';

class ConnexionPage extends StatefulWidget {
  const ConnexionPage({super.key});
  @override
  State<ConnexionPage> createState() {
    return connexionPageState();
  }
}

class connexionPageState extends State<ConnexionPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("page de connexion"),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            // Navigation vers la deuxième page
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ListePersonneInterresse()),
            );
          },
          child: Icon(Icons.arrow_forward), // Icône du bouton
          tooltip: 'Aller à la page suivante',
        ));
  }
}
