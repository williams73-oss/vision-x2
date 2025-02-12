import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:vision_x/pages_primaires/page_d_acceuil_etudiant.dart'; // Assurez-vous d'importer la page de validation

class FormulaireEtudiant extends StatefulWidget {
  @override
  _FormulaireEtudiantState createState() => _FormulaireEtudiantState();
}

class _FormulaireEtudiantState extends State<FormulaireEtudiant> {
  bool isChecked = false; // Variable pour l'état de la case à cocher
  File? Img;
  // fonction pour prendre une image de la gallery
  Future _pickToGalllery(int index) async {
    final returnedImg =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (returnedImg == null) return;

    setState(() {
      Img = File(returnedImg!.path);
    });
  }

  // Fonction pour soumettre le formulaire
  void submitForm() {
    if (isChecked) {
      // Si la case est cochée, rediriger vers la page d'attente de validation
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) =>
                PageDAcceuilEtudiant()), // Dirige vers la page d'attente
      );
    } else {
      // Si la case n'est pas cochée, afficher un message d'erreur
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
                'Veuillez confirmer que les informations sont correctes.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Compte Étudiant'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        // Utilisation de SingleChildScrollView pour rendre la page scrollable
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Titre principal et sous-titre
            Text(
              'Compte Étudiant',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('Remplissez les détails ci-dessous pour créer votre compte.'),
            SizedBox(height: 20),

            // Formulaire
            TextField(
              decoration: InputDecoration(labelText: 'Nom'),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Prénom'),
            ),
            Row(
              children: [
                Text('Statut:'),
                Radio(value: 'Élève', groupValue: null, onChanged: (value) {}),
                Text('Élève'),
                Radio(
                    value: 'Étudiant', groupValue: null, onChanged: (value) {}),
                Text('Étudiant'),
              ],
            ),
            Row(
              children: [
                Text('Genre:'),
                Radio(value: 'M', groupValue: null, onChanged: (value) {}),
                Text('M'),
                Radio(value: 'F', groupValue: null, onChanged: (value) {}),
                Text('F'),
              ],
            ),
            TextField(
              decoration:
                  InputDecoration(labelText: 'Établissement/Université'),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Classe/Année'),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Âge'),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Filière/Spécialité'),
            ),
            TextField(
              decoration:
                  InputDecoration(labelText: 'Numéro de téléphone personnel'),
            ),
            TextField(
              decoration: InputDecoration(
                  labelText: 'Numéro à contacter en cas de besoin'),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Adresse résidentielle'),
            ),
            TextField(
              decoration:
                  InputDecoration(labelText: 'Numéro étudiant/scolaire'),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Numéro CNIB'),
            ),
            // Téléchargement des documents
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Text('Téléchargez une photo de votre carte d\'identité'),
            ),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey, width: 1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // Ajouter la logique pour prendre ou télécharger la photo ici
                    },
                    child:
                        Text('Prendre une photo / Choisir depuis la galerie'),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Text('Soumettez une photo personnelle'),
            ),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey, width: 1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // Ajouter la logique pour prendre ou télécharger la photo ici
                    },
                    child:
                        Text('Prendre une photo / Choisir depuis la galerie'),
                  ),
                ],
              ),
            ),

            // Confirmation
            Padding(
              padding: const EdgeInsets.symmetric(
                  vertical: 10.0), // Espacement autour de la confirmation
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Checkbox(
                    value: isChecked,
                    onChanged: (bool? value) {
                      setState(() {
                        isChecked =
                            value!; // Mettre à jour l'état de la case à cocher
                      });
                    },
                  ),
                  Text(
                    'Je confirme que mes informations sont correctes',
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),

// Espacement entre la confirmation et le bouton
            SizedBox(height: 20),

// Bouton Soumettre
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
