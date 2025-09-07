import 'package:flutter/material.dart';
import 'package:vision_x/pages_achat_second_choix/achat_second_choix.dart';
import 'package:vision_x/pages_autres/service_client.dart';
import 'package:vision_x/pages_primaires/information_entreprise.dart';
import 'package:vision_x/pages_primaires/page_d_acceuil_etudiant.dart';
import 'package:vision_x/pages_vente_premier_choix/acceuil_vente_premier_choix.dart';
import 'package:vision_x/pages_vente_second_choix/acceuil_vente_second_choix.dart';


class DrawersPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.black, // Fond noir pour le Drawer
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
              description: "Accédez aux informations sur notre entreprise.",
              page: InformationEntreprise()
            ),
            // Option 2 : Vente premier choix
            _buildDrawerItem(
              context,
              title: 'BOUTIQUE EN LIGNE',
              icon: Icons.store,
              description: "Explorez nos boutiques en ligne pour acheter des produits divers.",
              page: AcceuilVentePremierChoix(),
            ),
            // Option 3 : Vente second choix
            _buildDrawerItem(
              context,
              title: 'VENTE SECOND CHOIX',
              icon: Icons.shopping_cart,
              description: "Explorez nos produits de second choix.",
              page: AcceuilVenteSecondChoix()
            ),
            // Option 4 : Achat second choix
            _buildDrawerItem(
              context,
              title: 'ACHAT SECOND CHOIX',
              icon: Icons.shopping_bag,
              description: "Achetez des produits de second choix.",
              page: AchatSecondChoix()
            ),
            // Option 5 : Service livraison transport
            _buildDrawerItem(
              context,
              title: 'SERVICE LIVRAISON TRANSPORT',
              icon: Icons.local_shipping,
              description: "Demandez un service de livraison et de transport rapide pour vos produits.",
              page: PageDAcceuilEtudiant(), // La page reste la même
            ),
            // Option 6 : Contacter l'agence
            _buildDrawerItem(
              context,
              title: 'CONTACTER L\'AGENCE',
              icon: Icons.contact_mail,
              description: "Envoyez-nous vos questions, suggestions ou demandes de support.",
              page: ServiceClient()
            ),
          ],
        ),
      ),
    );
  }

  // Widget pour un élément du Drawer
  Widget _buildDrawerItem(BuildContext context, {required String title, required IconData icon, required String description, required Widget page}) {
    return ListTile(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),  // Utilisation de Navigator.push pour conserver la pile de navigation
        );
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
