import 'package:flutter/material.dart';
import 'package:vision_x/pages_d_expedition/acceuil_expediteur.dart';
import 'package:vision_x/pages_du_conducteur/acceuil_conducteur.dart';
import 'package:vision_x/pages_du_passager/acceuil_passager.dart';
import 'package:vision_x/pages_lecture_pub/pub.dart';
import 'package:vision_x/pages_reception_de_collis/acceuil_recepteur.dart';

class PageDAcceuilEtudiant extends StatelessWidget {
  // Fonction de navigation en fonction du service sélectionné
  void _navigateToServicePage(String serviceType, BuildContext context) {
    Widget page;
    
    // Déterminer quelle page afficher selon le service choisi
    switch (serviceType) {
      case 'fournirTransport':
        page = AcceuilConducteur();  // Page pour fournir un service de transport
        break;
      case 'demanderTransport':
        page = AcceuilPassager();  // Page pour demander un service de transport
        break;
      case 'envoyerColis':
        page = AcceuilExpediteur();  // Page pour envoyer un colis
        break;
      case 'recevoirColis':
        page = AcceuilRecepteur();  // Page pour recevoir un colis
        break;
      case 'lirePublicites':
        page = Pub();  // Page pour lire des publicités
        break;
      default:
        page = Container();  // Si aucun service n'est sélectionné, ne rien afficher
        break;
    }

    // Naviguer vers la page choisie
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Espace Étudiant'),
        backgroundColor: Colors.blue, // Couleur de fond de l'AppBar
      ),
      drawer: Drawer(
        // Contenu du Drawer (Menu latéral)
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              title: Text('Option 1'),
              onTap: () {
                // Action pour l'option 1
              },
            ),
            ListTile(
              title: Text('Option 2'),
              onTap: () {
                // Action pour l'option 2
              },
            ),
            ListTile(
              title: Text('Option 3'),
              onTap: () {
                // Action pour l'option 3
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: <Widget>[
            // Photo de profil de l'utilisateur au centre, plus grande
            CircleAvatar(
              radius: 60, // Plus grande photo de profil
              backgroundImage: AssetImage('assets/images.png'),
            ),
            SizedBox(height: 20), // Espacement entre la photo et le texte
            Text(
              'Bonjour M. XXX, bienvenue sur Vision-X.',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              'Que pouvons-nous faire pour vous aujourd\'hui ?',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            SizedBox(height: 40),

            // Liste des services avec des icônes et des titres
            Expanded(
              child: ListView(
                children: [
                  // Service 1 : Fournir un service de transport
                  _serviceTile('Fournir un service de transport', 'assets/transport1.png', 'fournirTransport', context),
                  SizedBox(height: 40),
                  // Service 2 : Demander un service de transport
                  _serviceTile('Demander un service de transport', 'assets/transport2.png', 'demanderTransport', context),
                  SizedBox(height: 40),
                  // Service 3 : Envoyer un colis
                  _serviceTile('Envoyer un colis', 'assets/package1.png', 'envoyerColis', context),
                  SizedBox(height: 40),
                  // Service 4 : Recevoir un colis
                  _serviceTile('Recevoir un service de colis', 'assets/package2.png', 'recevoirColis', context),
                  SizedBox(height: 40),
                  // Service 5 : Lire des publicités payantes
                  _serviceTile('Lire des publicités payantes', 'assets/ad1.png', 'lirePublicites', context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget pour un service avec l'image à gauche (leading)
  Widget _serviceTile(String title, String imageUrl, String serviceType, BuildContext context) {
    return ListTile(
      leading: Image.asset(
        imageUrl, // Image du service
        width: 20, // Taille réduite de l'image
        height: 20, // Taille réduite de l'image
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          overflow: TextOverflow.ellipsis, // Ajoute des "..." si le texte est trop long
        ),
        softWrap: true, // Permet au texte de se casser correctement sur plusieurs lignes
      ),
      onTap: () {
        // Utilisation du serviceType et context pour appeler la fonction de navigation
        _navigateToServicePage(serviceType, context);
      },
    );
  }
}