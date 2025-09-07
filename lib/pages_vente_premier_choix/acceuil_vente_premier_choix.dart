import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:vision_x/pages_autres/information_user.dart';
import 'package:vision_x/pages_autres/message.dart';
import 'package:vision_x/pages_vente_premier_choix/boutique_premier_choix.dart';
import 'package:vision_x/pages_vente_premier_choix/categorie_produit.dart';
import 'package:vision_x/pages_vente_premier_choix/panier.dart';
import 'package:vision_x/pages_vente_premier_choix/detail_boutique.dart';

class AcceuilVentePremierChoix extends StatefulWidget {
  const AcceuilVentePremierChoix({super.key});
  @override
  State<AcceuilVentePremierChoix> createState() {
    return AcceuilVentePremierChoixState();
  }
}

class AcceuilVentePremierChoixState extends State<AcceuilVentePremierChoix> {
  int _selectedIndex = 0;

  final List<String> categories = [
    'Électronique',
    'Mode',
    'Maison',
    'Beauté',
    'Sports',
    'Alimentation',
    'Santé',
    'Gaming',
    'Accessoires',
    'Auto-Moto'
  ];

  final List<Map<String, String>> products = List.generate(20, (index) {
    return {
      'image': 'assets/product${(index % 5) + 1}.jpg',
      'name': 'Produit ${index + 1}',
      'price': '${(index + 1) * 5}€',
    };
  });

  final List<String> boutiques = List.generate(10, (index) {
    return 'assets/boutique${(index % 5) + 1}.jpg';
  });

  // Fonction pour prendre une photo
  Future<void> _takePhoto(BuildContext context) async {
    final ImagePicker picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      // Utiliser la photo prise pour effectuer une recherche
      print('Photo prise: ${pickedFile.path}');
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Recherche par image effectuée !")));
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // Naviguer vers les différentes pages selon l'index
    switch (index) {
      case 1:
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => Message())); // Messagerie
        break;
      case 2:
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => Panier())); // Profil
        break;
      case 3:
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => InformationUser())); // Profil
        break;
      default:
        // Ne rien faire pour la première option (par exemple, la page d'accueil ou autres)
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Boutique en Ligne'),
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Champ de recherche pour les boutiques et produits
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Rechercher un produit ou une boutique...',
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.camera_alt),
                    onPressed: () => _takePhoto(context), // Prendre une photo
                  ),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
            // Section des Boutiques
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Espace des Boutiques',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  BoutiquesPage(boutiques: boutiques)));
                    },
                    child: Text('Voir plus'),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 90, // Taille du scroll des boutiques
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: boutiques.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                      onTap: () {
                        // Naviguer vers une page de détails de la boutique
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailBoutique(),
                          ),
                        );
                      },
                      child: CircleAvatar(
                        radius: 40,
                        backgroundImage: AssetImage(boutiques[index]),
                      ),
                    ),
                  );
                },
              ),
            ),
            // Section des Catégories avec scroll horizontal
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Catégories',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            SizedBox(
              height: 50, // Taille du scroll des catégories
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: ElevatedButton(
                      onPressed: () {
                        // Naviguer vers une page des produits par catégorie
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CategorieProduit(),
                          ),
                        );
                      },
                      child: Text(categories[index]),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                      ),
                    ),
                  );
                },
              ),
            ),
            // Section des Produits
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Espace de Produits',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            GridView.builder(
              shrinkWrap:
                  true, // Permet d'afficher le GridView dans SingleChildScrollView
              physics:
                  NeverScrollableScrollPhysics(), // Désactive le scroll interne
              padding: EdgeInsets.all(8),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.75,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                          child: Image.asset(products[index]['image']!,
                              fit: BoxFit.cover)),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(products[index]['name']!,
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(products[index]['price']!,
                            style: TextStyle(color: Colors.green)),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: 'Messagerie',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Panier',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: 'Profil',
          ),
        ],
        selectedItemColor:
            Colors.blue, // Changer la couleur de l'élément sélectionné
        unselectedItemColor:
            Colors.grey, // Changer la couleur des éléments non sélectionnés
        backgroundColor: Colors.black, // Changer la couleur de fond de la barre
      ),
    );
  }
}
