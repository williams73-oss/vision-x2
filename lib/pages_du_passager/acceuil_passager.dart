import 'package:flutter/material.dart';
import 'package:vision_x/pages_du_passager/liste_de_conducteur.dart';

class AcceuilPassager extends StatefulWidget {
  const AcceuilPassager({super.key});
  @override
  State<AcceuilPassager> createState() {
    return connexionPageState();
  }
}

class connexionPageState extends State<AcceuilPassager> {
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
                  builder: (context) => ListeDeConducteur()),
            );
          },
          child: Icon(Icons.arrow_forward), // Icône du bouton
          tooltip: 'Aller à la page suivante',
        ));
  }
}
