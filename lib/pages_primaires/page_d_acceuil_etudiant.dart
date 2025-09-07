import 'package:flutter/material.dart';
import 'package:vision_x/pages_d_expedition/acceuil_expediteur.dart';
import 'package:vision_x/pages_du_conducteur/acceuil_conducteur.dart';
import 'package:vision_x/pages_du_passager/acceuil_passager.dart';
import 'package:vision_x/pages_lecture_pub/liste_pub.dart';
import 'package:vision_x/pages_reception_de_collis/acceuil_recepteur.dart';
import 'package:vision_x/pages_vente_premier_choix/acceuil_vente_premier_choix.dart';
import 'package:vision_x/pages_vente_second_choix/acceuil_vente_second_choix.dart';
import 'package:vision_x/pages_primaires/information_entreprise.dart';
import 'package:vision_x/pages_achat_second_choix/achat_second_choix.dart';
import 'package:vision_x/pages_autres/service_client.dart';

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
        page = ListePub();  // Page pour lire des publicités
        break;
      case 'entreprise':
        page = InformationEntreprise();  // Page pour afficher les informations sur l'entreprise
        break;
      case 'boutiques':
        page = AcceuilVentePremierChoix();  // Page pour les boutiques en ligne
        break;
      case 'vendreSecondMain':
        page = AcceuilVenteSecondChoix();  // Page pour vendre un second main
        break;
      case 'acheterSecondMain':
        page = AchatSecondChoix();  // Page pour acheter un second main
        break;
    case 'livraison':
  // Fermer le Drawer sans navigation
  Navigator.of(context).pop(); // Ferme le Drawer sans changer de page
  return;

      case 'contact':
        page = ServiceClient();  // Page pour contacter l'agence
        break;
      default:
        page = Container();  // Si aucun service n'est sélectionné, ne rien afficher
        break;
    }

    // Naviguer vers la page choisie sauf pour "livraison"
    if (serviceType != 'livraison') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => page),
      );
    }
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
        child: Container(
          color: Colors.black,  // Fond noir pour le Drawer
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.blueAccent,  // Fond de l'entête du Drawer
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Text(
                  'Menu Principal',
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              // Option 1 : Information sur l'entreprise
              _buildDrawerItem(
                context,
                title: 'INFORMATION SUR L\'ENTREPRISE',
                icon: Icons.info_outline,
                description: "Accédez aux informations sur notre entreprise et son fonctionnement.",
                serviceType: 'entreprise',
              ),
              // Option 2 : Les boutiques en ligne
              _buildDrawerItem(
                context,
                title: 'BOUTIQUES EN LIGNE',
                icon: Icons.storefront,
                description: "Explorez nos boutiques en ligne pour acheter des produits divers.",
                serviceType: 'boutiques',
              ),
              // Option 3 : Vendre un second main
              _buildDrawerItem(
                context,
                title: 'VENDRE UN SECOND MAIN',
                icon: Icons.sell,
                description: "Vendez vos produits d'occasion facilement sur notre plateforme.",
                serviceType: 'vendreSecondMain',
              ),
              // Option 4 : Acheter un second main
              _buildDrawerItem(
                context,
                title: 'ACHETER SECOND MAIN',
                icon: Icons.shopping_cart,
                description: "Achetez des produits d'occasion à prix avantageux.",
                serviceType: 'acheterSecondMain',
              ),
              // Option 5 : Service livraison transport
              _buildDrawerItem(
                context,
                title: 'SERVICE LIVRAISON TRANSPORT',
                icon: Icons.local_shipping,
                description: "Demandez un service de livraison et de transport rapide pour vos produits.",
                serviceType: 'livraison',
              ),
              // Option 6 : Contacter l'agence
              _buildDrawerItem(
                context,
                title: 'CONTACTER L\'AGENCE',
                icon: Icons.contact_mail,
                description: "Envoyez-nous vos questions, suggestions ou demandes de support.",
                serviceType: 'contact',
              ),
            ],
          ),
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
        width: 150, // Taille réduite de l'image
        height: 150, // Taille réduite de l'image
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        softWrap: true, // Permet au texte de se casser correctement sur plusieurs lignes
        maxLines: null,
      ),
      onTap: () {
        // Utilisation du serviceType et context pour appeler la fonction de navigation
        _navigateToServicePage(serviceType, context);
      },
    );
  }

  // Méthode pour construire un élément du Drawer
  Widget _buildDrawerItem(BuildContext context, {required String title, required IconData icon, required String description, required String serviceType}) {
    return ListTile(
      onTap: () {
        _navigateToServicePage(serviceType, context);
      },
      contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),  // Padding pour l'espacement
      leading: Icon(
        icon,
        color: Colors.white,  // Icônes de couleur blanche
      ),
      title: Text(
        title,
        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        description,
        style: TextStyle(color: Colors.white70, fontSize: 14),
      ),
      tileColor: Colors.grey[850],  // Fond des éléments
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),  // Arrondir les bords
      ),
      hoverColor: Colors.blueAccent,  // Changement de couleur au survol
    );
  }
}
