import 'package:flutter/material.dart';

class InformationEntreprise extends StatefulWidget {
  const InformationEntreprise({super.key});
  @override
  State<InformationEntreprise> createState() {
    return InformationEntrepriseState();
  }
}

class InformationEntrepriseState extends State<InformationEntreprise> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Information Entreprise"),),
    );
  }
}
