import 'package:flutter/material.dart';

class DetailBoutique extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Détails de la Boutique'), backgroundColor: Colors.black),
      body: Center(
        child: Text("detail boutique")
      ),
    );
  }
}