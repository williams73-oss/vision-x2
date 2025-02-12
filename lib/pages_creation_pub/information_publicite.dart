import 'package:flutter/material.dart';

class InformationPublicite extends StatefulWidget {
  const InformationPublicite({super.key});
  @override
  State<InformationPublicite> createState() {
    return connexionPageState();
  }
}

class connexionPageState extends State<InformationPublicite> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("page de pub"),),
    );
  }
}