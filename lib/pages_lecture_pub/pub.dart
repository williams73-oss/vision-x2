import 'package:flutter/material.dart';

class Pub extends StatefulWidget {
  const Pub({super.key});
  @override
  State<Pub> createState() {
    return connexionPageState();
  }
}

class connexionPageState extends State<Pub> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("acceuil pub"),),
    );
  }
}