import 'package:flutter/material.dart';

class ServiceClient extends StatefulWidget {
  const ServiceClient({super.key});
  @override
  State<ServiceClient> createState() {
    return ServiceClientState();
  }
}

class ServiceClientState extends State<ServiceClient> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("page de connexion"),
      ),
    );
  }
}
