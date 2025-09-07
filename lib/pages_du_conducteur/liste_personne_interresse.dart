// import 'package:flutter/material.dart';
// import 'package:vision_x/pages_primaires/drawers_page.dart';

// class ListePersonneInterresse extends StatefulWidget {
//   @override
//   State<ListePersonneInterresse> createState() {
//   return ListePersonneInterresseState();
//   }
// }

// class  ListePersonneInterresseState extends  State<ListePersonneInterresse> {
//   bool showPersonnes = false;
//   bool showColis = false;

//   final List<Map<String, String>> personnes = [
//     {"id": "XXX", "distance": "1KM", "destination": "Destination A", "icon": "👥"},
//     {"id": "YYY", "distance": "2KM", "destination": "Destination B", "icon": "🚶‍♂️"},
//     {"id": "ZZZ", "distance": "3KM", "destination": "Destination C", "icon": "🚶‍♀️"},
//   ];

//   final List<Map<String, String>> colis = [
//     {"id": "AAA", "distance": "1KM", "destination": "Destination X", "type": "Sac à main", "nbr": "1", "poids": "1Kg"},
//     {"id": "BBB", "distance": "3KM", "destination": "Destination Y", "type": "Colis moyen", "nbr": "2", "poids": "5Kg"},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Transport Service", style: TextStyle(fontWeight: FontWeight.bold)),
//         backgroundColor: Colors.black87,
//         foregroundColor: Colors.white,
//       ),
//       drawer: DrawersPage(),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(10.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Section Personnes
//             Container(
//               decoration: BoxDecoration(
//                 color: Colors.black87,
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Column(
//                 children: [
//                   ListTile(
//                     leading: Icon(Icons.people, color: Colors.white),
//                     title: Text(
//                       "📍 Liste des personnes partageant votre route",
//                       style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
//                     ),
//                     trailing: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         IconButton(
//                           icon: Icon(Icons.add, color: Colors.white),
//                           onPressed: () {
//                             // Action pour ajouter une personne (peut être implémentée plus tard)
//                           },
//                         ),
//                         IconButton(
//                           icon: Icon(showPersonnes ? Icons.expand_less : Icons.expand_more, color: Colors.white),
//                           onPressed: () => setState(() => showPersonnes = !showPersonnes),
//                         ),
//                       ],
//                     ),
//                   ),
//                   if (showPersonnes)
//                     Column(
//                       children: personnes.map((personne) {
//                         return Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                           child: ListTile(
//                             leading: Text(personne["icon"]!, style: TextStyle(fontSize: 24)),
//                             title: Text("ID: ${personne["id"]} - ${personne["distance"]}"),
//                             subtitle: Text("Destination: ${personne["destination"]}"),
//                             onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage())),
//                           ),
//                         );
//                       }).toList(),
//                     ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 10),

//             // Section Colis
//             Container(
//               decoration: BoxDecoration(
//                 color: Colors.black87,
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Column(
//                 children: [
//                   ListTile(
//                     leading: Icon(Icons.local_shipping, color: Colors.white),
//                     title: Text(
//                       "📦 Liste des colis partageant votre route",
//                       style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
//                     ),
//                     trailing: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         IconButton(
//                           icon: Icon(Icons.add, color: Colors.white),
//                           onPressed: () {
//                             // Action pour ajouter un colis (peut être implémentée plus tard)
//                           },
//                         ),
//                         IconButton(
//                           icon: Icon(showColis ? Icons.expand_less : Icons.expand_more, color: Colors.white),
//                           onPressed: () => setState(() => showColis = !showColis),
//                         ),
//                       ],
//                     ),
//                   ),
//                   if (showColis)
//                     Column(
//                       children: colis.map((colisItem) {
//                         return Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                           child: ListTile(
//                             leading: Icon(Icons.inventory, color: Colors.blue),
//                             title: Text("ID: ${colisItem["id"]} - ${colisItem["distance"]}"),
//                             subtitle: Text("Destination: ${colisItem["destination"]}\n${colisItem["type"]} (${colisItem["nbr"]} x ${colisItem["poids"]})"),
//                             onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage())),
//                           ),
//                         );
//                       }).toList(),
//                     ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class DetailPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Détails")),
//       body: Center(child: Text("Page de détails à venir...")),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:vision_x/pages_primaires/drawers_page.dart';
import 'package:vision_x/pages_du_conducteur/detail_page.dart';
class ListePersonneInterresse extends StatefulWidget {
  @override
  State<ListePersonneInterresse> createState() => ListePersonneInterresseState();
}

class ListePersonneInterresseState extends State<ListePersonneInterresse> {
  bool showPersonnes = false;
  bool showColis = false;

  final List<Map<String, String>> personnes = [
    {"id": "XXX", "distance": "1KM", "destination": "Destination A", "icon": "👥"},
    {"id": "YYY", "distance": "2KM", "destination": "Destination B", "icon": "🚶‍♂️"},
    {"id": "ZZZ", "distance": "3KM", "destination": "Destination C", "icon": "🚶‍♀️"},
  ];

  final List<Map<String, String>> colis = [
    {"id": "AAA", "distance": "1KM", "destination": "Destination X", "type": "Sac à main", "nbr": "1", "poids": "1Kg"},
    {"id": "BBB", "distance": "3KM", "destination": "Destination Y", "type": "Colis moyen", "nbr": "2", "poids": "5Kg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Transport Service", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
      ),
      drawer: DrawersPage(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section Personnes
            Container(
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.people, color: Colors.white),
                    title: Text(
                      "📍 Liste des personnes partageant votre route",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.add, color: Colors.white),
                          onPressed: () {
                            // Ajouter une personne
                          },
                        ),
                        IconButton(
                          icon: Icon(showPersonnes ? Icons.expand_less : Icons.expand_more, color: Colors.white),
                          onPressed: () => setState(() => showPersonnes = !showPersonnes),
                        ),
                      ],
                    ),
                  ),
                  if (showPersonnes)
                    Column(
                      children: personnes.map((personne) {
                        return Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          child: ListTile(
                            leading: Text(personne["icon"]!, style: TextStyle(fontSize: 24)),
                            title: Text("ID: ${personne["id"]} - ${personne["distance"]}"),
                            subtitle: Text("Destination: ${personne["destination"]}"),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailPage(data: personne, type: 'personne'),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                ],
              ),
            ),
            SizedBox(height: 10),

            // Section Colis
            Container(
              decoration: BoxDecoration(
                color: Colors.black87,


borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.local_shipping, color: Colors.white),
                    title: Text(
                      "📦 Liste des colis partageant votre route",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.add, color: Colors.white),
                          onPressed: () {
                            // Ajouter un colis
                          },
                        ),
                        IconButton(
                          icon: Icon(showColis ? Icons.expand_less : Icons.expand_more, color: Colors.white),
                          onPressed: () => setState(() => showColis = !showColis),
                        ),
                      ],
                    ),
                  ),
                  if (showColis)
                    Column(
                      children: colis.map((colisItem) {
                        return Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          child: ListTile(
                            leading: Icon(Icons.inventory, color: Colors.blue),
                            title: Text("ID: ${colisItem["id"]} - ${colisItem["distance"]}"),
                            subtitle: Text("Destination: ${colisItem["destination"]}\n${colisItem["type"]} (${colisItem["nbr"]} x ${colisItem["poids"]})"),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailPage(data: colisItem, type: 'colis'),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
