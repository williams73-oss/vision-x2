import 'package:flutter/material.dart';

class PageDAcceuilPro extends StatefulWidget {
  const PageDAcceuilPro({super.key});
  @override
  State<PageDAcceuilPro> createState() {
    return connexionPageState();
  }
}

class connexionPageState extends State<PageDAcceuilPro> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("bienvenue a la page acceuil pro"),),
    );
  }
}
