import 'package:flutter/material.dart';

class Message extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Messagerie'), backgroundColor: Colors.black),
      body: Center(
        child: Text('Page de messagerie'),
      ),
    );
  }
}