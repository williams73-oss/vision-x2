import 'package:flutter/material.dart';

class GenererCodeOtp extends StatefulWidget {
  const GenererCodeOtp({super.key});
  @override
  State<GenererCodeOtp> createState() {
    return connexionPageState();
  }
}

class connexionPageState extends State<GenererCodeOtp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("page de connexion"),),
    );
  }
}