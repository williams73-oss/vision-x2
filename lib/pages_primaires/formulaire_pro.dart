import 'package:flutter/material.dart';
import 'package:vision_x/pages_primaires/page_d_acceuil_pro.dart';

class FormulairePro extends StatefulWidget {
  @override
  _FormulaireProState createState() => _FormulaireProState();
}

class _FormulaireProState extends State<FormulairePro> {
  bool isChecked = false; // Variable pour gérer l'état de la case à cocher

  // Fonction de soumission
  void submitForm() {
    if (isChecked) {
      // Si l'utilisateur a coché la case "Je confirme que les informations sont correctes",
      // on le redirige vers la page d'attente de validation.
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => PageDAcceuilPro()),
      );
    } else {
      // Si la case n'est pas cochée, afficher un message d'erreur ou faire une autre action.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Veuillez confirmer que les informations sont correctes.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Compte Professionnel'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(  // Utilisation de SingleChildScrollView pour rendre la page scrollable
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Titre principal et sous-titre
            Text(
              'Compte Professionnel',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('Remplissez les détails ci-dessous pour créer votre compte.'),
            SizedBox(height: 20),
            
            // Champs de texte pour le formulaire
            TextField(
              decoration: InputDecoration(labelText: 'Nom'),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Prénom'),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Adresse du bureau'),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Adresse résidentielle'),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Bref aperçu de votre activité'),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Numéro CNIB'),
            ),
            
            // Téléchargement des documents
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Text('Téléchargez une photo de votre carte d\'identité'),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Text('Soumettez une photo personnelle'),
            ),
            
            // Case à cocher pour confirmation
            Row(
              children: [
                Checkbox(
                  value: isChecked,
                  onChanged: (bool? value) {
                    setState(() {
                      isChecked = value!;
                    });
                  },
                ),
                Text('Je confirme que les informations sont correctes'),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: submitForm,
              child: Text('Soumettre'),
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
    );
  }
}


