import 'package:flutter/material.dart';

class CategorieProduit extends StatelessWidget {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Produits de la catégorie '), backgroundColor: Colors.black),
      body: Center(
        child: Text('Affichage des produits pour la catégorie '),
      ),
    );
  }
}