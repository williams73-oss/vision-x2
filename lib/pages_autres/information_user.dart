import 'package:flutter/material.dart';

class InformationUser extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mon Profil'), backgroundColor: Colors.black),
      body: Center(
        child: Text('Page de profil utilisateur'),
      ),
    );
  }
}
