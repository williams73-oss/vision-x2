import 'package:flutter/material.dart';
import 'package:vision_x/pages_d_expedition/information_du_collis.dart';

class AcceuilExpediteur extends StatefulWidget {
  const AcceuilExpediteur({super.key});
  @override
  State<AcceuilExpediteur> createState() {
    return connexionPageState();
  }
}

class connexionPageState extends State<AcceuilExpediteur> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("page acceuil passager"),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            // Navigation vers la deuxième page
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => InformationDuCollis()),
            );
          },
          child: Icon(Icons.arrow_forward), // Icône du bouton
          tooltip: 'Aller à la page suivante',
        ));
  }
}
