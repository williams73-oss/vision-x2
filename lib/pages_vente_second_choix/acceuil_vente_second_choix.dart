import 'package:flutter/material.dart';

class AcceuilVenteSecondChoix extends StatefulWidget{
  const AcceuilVenteSecondChoix({super.key});
  @override
  State<AcceuilVenteSecondChoix> createState() {
    return AcceuilVenteSecondChoixState();
  }
}

class  AcceuilVenteSecondChoixState extends State<AcceuilVenteSecondChoix> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("page de connexion"),),
    );
  }
}