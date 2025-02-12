import 'package:flutter/material.dart';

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
      appBar: AppBar(title: Text("acceuil expiditeur"),),
    );
  }
}