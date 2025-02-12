import 'package:flutter/material.dart';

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
      appBar: AppBar(title: Text("acceuil recepteur"),),
    );
  }
}