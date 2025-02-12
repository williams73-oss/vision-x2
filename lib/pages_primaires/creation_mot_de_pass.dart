import 'package:flutter/material.dart';

class CreationMotDePass extends StatefulWidget {
  const CreationMotDePass({super.key});
  @override
  State<CreationMotDePass> createState() {
    return CreationMotDePassState();
  }
}

class CreationMotDePassState extends State<CreationMotDePass> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Creation Mot De Pass"),),
    );
  }
}
