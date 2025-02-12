import 'package:flutter/material.dart';
import 'package:vision_x/pages_primaires/formulaire_etudiant.dart';
import 'package:vision_x/pages_primaires/formulaire_pro.dart';

class ChoixDeCompte extends StatefulWidget {
  const ChoixDeCompte({super.key});
  @override
  State<ChoixDeCompte> createState() {
    return choixdecomptestate();
  }
}

class choixdecomptestate extends State<ChoixDeCompte> {
  String selectedAccount = '';
  // Constructeur pour récupérer le type de compte



  // Fonction pour naviguer vers la page suivante selon le type de compte
  void navigateToNextPage() {
    if (selectedAccount == 'Étudiant') {
      // Naviguer vers la page du compte étudiant
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => FormulaireEtudiant()),
      );
    } else if (selectedAccount == 'Professionnel') {
      // Naviguer vers la page du compte professionnel
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => FormulairePro()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Vision X',selectionColor: Colors.white,),
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Text(
                'Choix du type de compte',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,  // Centrer le texte
              ),
              SizedBox(height: 40),
              // Images séparées en haut, pour chaque type de compte
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Image.asset(
                        'assets/student_image.png', // Image pour le compte étudiant
                        width: 40,
                        height: 40,
                      ),
                    ],
                  ),
                  SizedBox(width: 20), // Espace entre les images
                  Column(
                    children: [
                      Image.asset(
                        'assets/business_image.png', // Image pour le compte professionnel
                        width: 40,
                        height: 40,
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 40),
              // Boîtes de sélection de compte disposées horizontalement
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Boîte "Compte Étudiant"
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedAccount = 'Étudiant';
                      });
                    },
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      width: 140,  // Augmenter la largeur pour plus de texte
                      height: 200,  // Augmenter la hauteur pour plus de texte
                      margin: EdgeInsets.symmetric(horizontal: 10),
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: selectedAccount == 'Étudiant'
                            ? Colors.blue.shade700
                            : Colors.blue.shade300,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: selectedAccount == 'Étudiant'
                                ? Colors.blueAccent
                                : Colors.transparent,
                            spreadRadius: 2,
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Compte Étudiant',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 10),
                          Center(
                            child: Text(
                              'Accédez au covoiturage et aux services entre étudiants',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.white70),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Boîte "Compte Professionnel"
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedAccount = 'Professionnel';
                      });
                    },
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      width: 140,  // Augmenter la largeur pour plus de texte
                      height: 200,  // Augmenter la hauteur pour plus de texte
                      margin: EdgeInsets.symmetric(horizontal: 10),
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: selectedAccount == 'Professionnel'
                            ? Colors.orange.shade700
                            : Colors.orange.shade300,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: selectedAccount == 'Professionnel'
                                ? Colors.orangeAccent
                                : Colors.transparent,
                            spreadRadius: 2,
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Compte Professionnel',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Offrez des services de livraison uniquement',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40),
              // Bouton "Continuer"
              ElevatedButton(
                onPressed: navigateToNextPage,
                child: Text('Continuer'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade600,
                  padding: EdgeInsets.symmetric(horizontal: 50, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
