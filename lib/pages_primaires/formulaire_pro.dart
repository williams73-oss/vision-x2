import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart'; // Importer Supabase
import 'package:vision_x/pages_primaires/page_d_acceuil_pro.dart'; // Page d'accueil professionnel

class FormulairePro extends StatefulWidget {
  const FormulairePro({super.key});

  @override
  State<FormulairePro> createState() {
    return FormulaireProState();
  }
}

class FormulaireProState extends State<FormulairePro> {
  bool isChecked = false; // Variable pour l'état de la case à cocher
  File? Img1; // Pour la photo de la carte d'identité
  File? Img2; // Pour la photo personnelle

  bool isSelected1 = false;
  bool isSelected2 = false;

  // Contrôleurs pour récupérer les valeurs du formulaire
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _telController = TextEditingController();
  final TextEditingController _adresseController = TextEditingController();
  final TextEditingController _adresseBureauController =
      TextEditingController();
  final TextEditingController _numCNIBController = TextEditingController();

  String? _genre;

  get fileName_ => null; // M ou F

  // Fonction pour prendre une image avec la caméra (photo de la carte d'identité)
  Future _pickFromCamera1() async {
    final returnedImg =
        await ImagePicker().pickImage(source: ImageSource.camera);
    if (returnedImg == null) return;

    setState(() {
      isSelected1 = true;
      Img1 = File(returnedImg.path);
    });
  }

  // Fonction pour choisir une image depuis la galerie (photo de la carte d'identité)
  Future _pickFromGallery1() async {
    final returnedImg =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (returnedImg == null) return;

    setState(() {
      isSelected1 = true;
      Img1 = File(returnedImg.path);
    });
  }

  // Fonction pour prendre une image avec la caméra (photo personnelle)
  Future _pickFromCamera2() async {
    final returnedImg =
        await ImagePicker().pickImage(source: ImageSource.camera);
    if (returnedImg == null) return;

    setState(() {
      isSelected2 = true;
      Img2 = File(returnedImg.path);
    });
  }

  // Fonction pour choisir une image depuis la galerie (photo personnelle)
  Future _pickFromGallery2() async {
    final returnedImg =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (returnedImg == null) return;

    setState(() {
      isSelected2 = true;
      Img2 = File(returnedImg.path);
    });
  }

  // Fonction pour télécharger les images sur Supabase Storage
  Future<String?> uploadImage(File image, String fileName) async {
    final supabase = Supabase.instance.client;
    final filePath = 'avatars/$fileName.jpg';

    try {
      final response = await supabase.storage.from('avatars').upload(
            filePath,
            image,
            fileOptions:
                const FileOptions(upsert: true), // Remplace si existe déjà
          );

      if (response.error == null) {
        return supabase.storage.from('avatars').getPublicUrl(filePath);
      } else {
        print("Erreur upload : ${response.error!.message}");
        return null;
      }
    } catch (e) {
      print("Exception : $e");
      return null;
    }
  }

  // Fonction pour soumettre le formulaire
  // Fonction pour soumettre le formulaire
  void submitForm() async {
    if (!isChecked) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
                'Veuillez confirmer que les informations sont correctes.')),
      );
      return;
    }

    try {
      // Étape 1 : Création du compte dans Supabase Auth avec ton code
      final AuthResponse res = await Supabase.instance.client.auth.signUp(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      // Vérification si l'utilisateur a été créé
      final session = res.session; // Récupérer la session
      final user = res.user; // Récupérer les informations de l'utilisateur

      if (user == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Échec de la création du compte.")),
        );
        return;
      }

      // Vérification de la session
      if (session == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Échec de la session. Veuillez réessayer.")),
        );
        return;
      }

      // Afficher des informations de session pour débogage
      print("Session Token : ${session.accessToken}");
      print("Utilisateur inscrit : ${user.email}");

      // Étape 2 : Récupération des valeurs des champs
      final nom = _nomController.text.trim();
      final prenom = _prenomController.text.trim();
      final email = _emailController.text.trim();
      final tel = _telController.text.trim();
      final adresse = _adresseController.text.trim();
      final adresseBureau = _adresseBureauController.text.trim();
      final numCNIB = _numCNIBController.text.trim();

      // Étape 3 : Upload des images et récupération des URLs
      String? photoCniUrl;
      String? photoPersoUrl;

      if (Img1 != null) {
        // Téléchargement de la photo CNI et récupération de l'URL
        photoCniUrl = await uploadImage(Img1!, 'photo_cni_${user.id}');
      }
      if (Img2 != null) {
        // Téléchargement de la photo personnelle et récupération de l'URL
        photoPersoUrl =
            await uploadImage(Img2!, 'photo_personnelle_${user.id}');
      }

      // Étape 4 : Enregistrement des données dans la table "profiles"
      final response = await Supabase.instance.client.from('profiles').insert({
        'user_id': user.id, // Lier l'utilisateur avec son profil
        'nom': nom,
        'prenom': prenom,
        'email': email,
        'telephone': tel,
        'adresse': adresse,
        'adresse_bureau': adresseBureau,
        'num_cnib': numCNIB,
        'genre': _genre,
        'account_type': 'professionnel', // Indiquer le type de compte
        'photo_cni': photoCniUrl, // URL de la photo CNI
        'photo_personnelle': photoPersoUrl, // URL de la photo personnelle
      });
      // Vérifier si l'enregistrement du profil dans la table "profiles" a échoué
      if (response.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(
                  'Erreur lors de l\'enregistrement du profil : ${response.error!.message}')),
        );
        return;
      }

      // Étape 5 : Redirection vers l'accueil professionnel
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => PageDAcceuilPro()),
      );
    } catch (e) {
      // Gestion des erreurs générales
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur inattendue : $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Compte Pro'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Compte Pro',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text('Remplissez les détails ci-dessous pour créer votre compte.'),

            SizedBox(height: 20),

            // Champs du formulaire
            TextField(
                controller: _nomController,
                decoration: InputDecoration(labelText: 'Nom')),
            TextField(
                controller: _prenomController,
                decoration: InputDecoration(labelText: 'Prénom')),
            Row(
              children: [
                Text('Genre:'),
                Radio(
                    value: 'M',
                    groupValue: _genre,
                    onChanged: (value) => setState(() {
                          _genre = value;
                        })),
                Text('M'),
                Radio(
                    value: 'F',
                    groupValue: _genre,
                    onChanged: (value) => setState(() {
                          _genre = value;
                        })),
                Text('F'),
              ],
            ),
            TextField(
                controller: _emailController,
                decoration: InputDecoration(labelText: 'Email')),
            TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(labelText: 'Mot de passe')),
            TextField(
                controller: _telController,
                decoration: InputDecoration(labelText: 'Numéro de téléphone')),
            TextField(
                controller: _adresseController,
                decoration:
                    InputDecoration(labelText: 'Adresse résidentielle')),
            TextField(
                controller: _adresseBureauController,
                decoration: InputDecoration(labelText: 'Adresse du bureau')),
            TextField(
                controller: _numCNIBController,
                decoration: InputDecoration(labelText: 'Numéro CNIB')),
// Téléchargement des documents
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Text(
                'Téléchargez une photo de votre carte d\'identité',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),

            isSelected1
                ? Center(
                    child: Column(
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width * 0.55,
                          height: 100,
                          child: Image.file(
                            Img1!,
                            fit: BoxFit.fill,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(5),
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                isSelected1 = false;
                              });
                            },
                            child: Text('Prendre une autre photo',
                                style: TextStyle(color: Colors.blue)),
                          ),
                        )
                      ],
                    ),
                  )
                : Container(
                    padding: EdgeInsets.all(10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                _pickFromCamera1(); // Prendre une photo avec la caméra
                              },
                              child: Icon(
                                Icons.photo_camera,
                                size: 40,
                              ),
                            ),
                            Text(
                              'Appareil photo',
                              style: TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.bold),
                            )
                          ],
                        ),
                        SizedBox(
                            width: 20), // Espacement entre les deux boutons
                        Column(
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                _pickFromGallery1(); // Sélectionner une photo depuis la galerie
                              },
                              child: Icon(Icons.photo, size: 40),
                            ),
                            Text(
                              'Galerie',
                              style: TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.bold),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),

            SizedBox(
              height: 10,
            ),

            Divider(
              color: Colors.black,
              height: 1,
            ),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Text('Soumettez une photo personnelle',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),

            isSelected2
                ? Center(
                    child: Column(
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width * 0.3,
                          height: 100,
                          child: Image.file(
                            Img2!,
                            fit: BoxFit.fill,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(5),
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                isSelected2 = false;
                              });
                            },
                            child: Text('Prendre une autre photo',
                                style: TextStyle(color: Colors.blue)),
                          ),
                        )
                      ],
                    ),
                  )
                : Container(
                    padding: EdgeInsets.all(10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                _pickFromCamera2(); // Prendre une photo avec la caméra
                              },
                              child: Icon(
                                Icons.photo_camera,
                                size: 40,
                              ),
                            ),
                            Text(
                              'Appareil photo',
                              style: TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.bold),
                            )
                          ],
                        ),
                        SizedBox(
                            width: 20), // Espacement entre les deux boutons
                        Column(
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                _pickFromGallery2(); // Sélectionner une photo depuis la galerie
                              },
                              child: Icon(Icons.photo, size: 40),
                            ),
                            Text(
                              'Galerie',
                              style: TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.bold),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),

            // Confirmation
            Padding(
              padding: const EdgeInsets.symmetric(
                  vertical: 20.0), // Espacement autour de la confirmation
              child: Row(
                children: [
                  // Case à cocher avec texte
                  Checkbox(
                    value: isChecked,
                    onChanged: (bool? value) {
                      setState(() {
                        isChecked = value!;
                      });
                    },
                  ),
                  Expanded(
                    child: Text(
                      'Je confirme que mes informations sont correctes',
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(
                height: 30), // Espacement entre la confirmation et le bouton

// Bouton Soumettre
            ElevatedButton(
              onPressed: submitForm,
              child: Text('Soumettre',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade600, // Couleur du bouton
                padding: EdgeInsets.symmetric(
                    horizontal: 50, vertical: 12), // Espacement du texte
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(12), // Coins arrondis du bouton
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

extension on String {
  get error => null;
}