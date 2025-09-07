import 'package:flutter/material.dart';
import 'package:vision_x/pages_reception_de_collis/information.dart';

class AcceuilRecepteur extends StatefulWidget {
  const AcceuilRecepteur({super.key});
  @override
  State<AcceuilRecepteur> createState() {
    return connexionPageState();
  }
}

class connexionPageState extends State<AcceuilRecepteur> {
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
                  builder: (context) => Information()),
            );
          },
          child: Icon(Icons.arrow_forward), // Icône du bouton
          tooltip: 'Aller à la page suivante',
        ));
  }
}
