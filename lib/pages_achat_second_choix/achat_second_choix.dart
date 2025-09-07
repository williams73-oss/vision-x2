import 'package:flutter/material.dart';

class AchatSecondChoix extends StatefulWidget {
  const AchatSecondChoix({super.key});
  @override
  State<AchatSecondChoix> createState() {
    return AchatSecondChoixState();
  }
}

class AchatSecondChoixState extends State<AchatSecondChoix> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("page de connexion"),
      ),
    );
  }
}
