import 'package:flutter/material.dart';

class BoutiquesPage extends StatelessWidget {
  final List<String> boutiques;

  BoutiquesPage({required this.boutiques});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Toutes les Boutiques'), backgroundColor: Colors.black),
      body: GridView.builder(
        padding: EdgeInsets.all(8),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: boutiques.length,
        itemBuilder: (context, index) {
          return Card(
            child: Column(
              children: [
                Expanded(child: Image.asset(boutiques[index], fit: BoxFit.cover)),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('Boutique ${index + 1}', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
