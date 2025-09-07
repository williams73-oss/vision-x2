// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:supabase_flutter/supabase_flutter.dart'; // Importer Supabase
// import 'package:vision_x/pages_primaires/page_d_acceuil_etudiant.dart'; // Page d'accueil étudiant

// class FormulaireEtudiant extends StatefulWidget {
//   const FormulaireEtudiant({super.key});

//   @override
//   State<FormulaireEtudiant> createState() {
//     return FormulaireEtudiantState();
//   }
// }

// class FormulaireEtudiantState extends State<FormulaireEtudiant> {
//   bool isChecked = false; // Variable pour l'état de la case à cocher
//   File? Img1; // Pour la photo de la carte d'identité
//   File? Img2; // Pour la photo personnelle

//   bool isSelected1 = false;
//   bool isSelected2 = false;

//   // Contrôleurs pour récupérer les valeurs du formulaire
//   final TextEditingController _nomController = TextEditingController();
//   final TextEditingController _prenomController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _ageController = TextEditingController();
//   final TextEditingController _filiereController = TextEditingController();
//   final TextEditingController _telController = TextEditingController();
//   final TextEditingController _adresseController = TextEditingController();
//   final TextEditingController _numEtudiantController = TextEditingController();
//   final TextEditingController _numCNIBController = TextEditingController();

//   String? _statut; // Élève ou Étudiant
//   String? _genre;

//   get fileName_ => null; // M ou F

//   // Fonction pour prendre une image avec la caméra
//   Future _pickFromCamera1() async {
//     final returnedImg = await ImagePicker().pickImage(source: ImageSource.camera);
//     if (returnedImg == null) return;

//     setState(() {
//       isSelected1 = true;
//       Img1 = File(returnedImg.path);
//     });
//   }

//   // Fonction pour choisir une image depuis la galerie
//   Future _pickFromGallery1() async {
//     final returnedImg = await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (returnedImg == null) return;

//     setState(() {
//       isSelected1 = true;
//       Img1 = File(returnedImg.path);
//     });
//   }

//   // Fonction pour prendre une image avec la caméra (photo personnelle)
//   Future _pickFromCamera2() async {
//     final returnedImg = await ImagePicker().pickImage(source: ImageSource.camera);
//     if (returnedImg == null) return;

//     setState(() {
//       isSelected2 = true;
//       Img2 = File(returnedImg.path);
//     });
//   }

//   // Fonction pour choisir une image depuis la galerie (photo personnelle)
//   Future _pickFromGallery2() async {
//     final returnedImg = await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (returnedImg == null) return;

//     setState(() {
//       isSelected2 = true;
//       Img2 = File(returnedImg.path);
//     });
//   }

//  Future<String?> uploadImage(File image, String fileName) async {
//   final supabase = Supabase.instance.client;
//   final filePath = 'avatars/$fileName.jpg';

//   try {
//     final response = await supabase.storage.from('avatars').upload(
//       filePath,
//       image,
//       fileOptions: const FileOptions(upsert: true), // Remplace si existe déjà
//     );

//     if (response.error == null) {
//       return supabase.storage.from('avatars').getPublicUrl(filePath);
//     } else {
//       print("Erreur upload : ${response.error!.message}");
//       return null;
//     }
//   } catch (e) {
//     print("Exception : $e");
//     return null;
//   }
// }

//  // Fonction pour soumettre le formulaire
// void submitForm() async {
//   final supabase = Supabase.instance.client;

//   // Vérifier si l'utilisateur a confirmé ses informations
//   if (!isChecked) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('Veuillez confirmer que les informations sont correctes.')),
//     );
//     return;
//   }

//   try {
//     // 1️⃣ Création du compte utilisateur dans Supabase Auth
//     final AuthResponse res = await supabase.auth.signUp(
//       email: _emailController.text.trim(),
//       password: _passwordController.text.trim(),
//     );

//     // Vérification si l'inscription a échoué
//     if (res.error != null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Erreur lors de la création du compte : ${res.error!.message}')),
//       );
//       return;
//     }

//     if (res.user == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Erreur lors de la création du compte.')),
//       );
//       return;
//     }

//     // La session de l'utilisateur et ses informations
//     final Session? session = res.session;
//     final User? user = res.user;
//     print("Utilisateur inscrit : ${user?.email}");
//     print("Session Token : ${session?.accessToken}");

//     final userId = user!.id; // ID unique de l'utilisateur

//     // 2️⃣ Téléchargement des images et récupération des URLs
//     String? photoCniUrl;
//     String? photoPersoUrl;

//     if (Img1 != null) {
//       photoCniUrl = await uploadImage(Img1!, 'photo_cni_$userId');
//     }
//     if (Img2 != null) {
//       photoPersoUrl = await uploadImage(Img2!, 'photo_personnelle_$userId');
//     }

//     // 3️⃣ Enregistrer les informations supplémentaires dans "profiles"
//     final profileResponse = await supabase.from('profiles').insert([
//       {
//         'user_id': userId,  // Lier l'utilisateur à son profil avec user_id
//         'nom': _nomController.text.trim(),
//         'prenom': _prenomController.text.trim(),
//         'email': _emailController.text.trim(),
//         'age': int.tryParse(_ageController.text.trim()) ?? 0,  // Conversion de l'âge en entier
//         'filiere': _filiereController.text.trim(),
//         'telephone': _telController.text.trim(),
//         'adresse': _adresseController.text.trim(),
//         'num_etudiant': _numEtudiantController.text.trim(),
//         'num_cnib': _numCNIBController.text.trim(),
//         'statut': _statut,
//         'genre': _genre,
//         'account_type': 'etudiant',  // On identifie que c'est un étudiant
//         'photo_cni': photoCniUrl,
//         'photo_personnelle': photoPersoUrl,
//       }
//     ]);

//     if (profileResponse.error != null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Erreur lors de l\'enregistrement du profil : ${profileResponse.error!.message}')),
//       );
//       return;
//     }

//     // ✅ Rediriger vers la page d'accueil de l'étudiant
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (context) => PageDAcceuilEtudiant()),
//     );
//   } catch (e) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('Erreur inattendue : $e')),
//     );
//   }
// }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Compte Étudiant'),
//         backgroundColor: Colors.blue,
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: <Widget>[
//             Text('Compte Étudiant', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
//             SizedBox(height: 10),
//             Text('Remplissez les détails ci-dessous pour créer votre compte.'),

//             SizedBox(height: 20),

//             // Champs du formulaire
//             TextField(controller: _nomController, decoration: InputDecoration(labelText: 'Nom')),
//             TextField(controller: _prenomController, decoration: InputDecoration(labelText: 'Prénom')),
//             Row(
//               children: [
//                 Text('Statut:'),
//                 Radio(value: 'Élève', groupValue: _statut, onChanged: (value) => setState(() { _statut = value; })),
//                 Text('Élève'),
//                 Radio(value: 'Étudiant', groupValue: _statut, onChanged: (value) => setState(() { _statut = value; })),
//                 Text('Étudiant'),
//               ],
//             ),
//             Row(
//               children: [
//                 Text('Genre:'),
//                 Radio(value: 'M', groupValue: _genre, onChanged: (value) => setState(() { _genre = value; })),
//                 Text('M'),
//                 Radio(value: 'F', groupValue: _genre, onChanged: (value) => setState(() { _genre = value; })),
//                 Text('F'),
//               ],
//             ),
//             TextField(controller: _emailController, decoration: InputDecoration(labelText: 'Email')),
//             TextField(controller: _passwordController, obscureText: true, decoration: InputDecoration(labelText: 'Mot de passe')),
//             TextField(controller: _ageController, decoration: InputDecoration(labelText: 'Âge')),
//             TextField(controller: _filiereController, decoration: InputDecoration(labelText: 'Filière/Spécialité')),
//             TextField(controller: _telController, decoration: InputDecoration(labelText: 'Numéro de téléphone')),
//             TextField(controller: _adresseController, decoration: InputDecoration(labelText: 'Adresse résidentielle')),
//             TextField(controller: _numEtudiantController, decoration: InputDecoration(labelText: 'Numéro étudiant/scolaire')),
//             TextField(controller: _numCNIBController, decoration: InputDecoration(labelText: 'Numéro CNIB')),

//             // Téléchargement des documents
// Padding(
//   padding: const EdgeInsets.symmetric(vertical: 10.0),
//   child: Text(
//     'Téléchargez une photo de votre carte d\'identité',
//     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//   ),
// ),

// isSelected1
//     ? Center(
//         child: Column(
//           children: [
//             Container(
//               width: MediaQuery.of(context).size.width * 0.55,
//               height: 100,
//               child: Image.file(
//                 Img1!,
//                 fit: BoxFit.fill,
//               ),
//             ),
//             Padding(
//               padding: EdgeInsets.all(5),
//               child: InkWell(
//                 onTap: () {
//                   setState(() {
//                     isSelected1 = false;
//                   });
//                 },
//                 child: Text('Prendre une autre photo', style: TextStyle(color: Colors.blue)),
//               ),
//             )
//           ],
//         ),
//       )
//     : Container(
//         padding: EdgeInsets.all(10),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Column(
//               children: [
//                 ElevatedButton(
//                   onPressed: () {
//                     _pickFromCamera1(); // Prendre une photo avec la caméra
//                   },
//                   child: Icon(
//                     Icons.photo_camera,
//                     size: 40,
//                   ),
//                 ),
//                 Text(
//                   'Appareil photo',
//                   style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
//                 )
//               ],
//             ),
//             SizedBox(width: 20), // Espacement entre les deux boutons
//             Column(
//               children: [
//                 ElevatedButton(
//                   onPressed: () {
//                     _pickFromGallery1(); // Sélectionner une photo depuis la galerie
//                   },
//                   child: Icon(Icons.photo, size: 40),
//                 ),
//                 Text(
//                   'Galerie',
//                   style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
//                 )
//               ],
//             ),
//           ],
//         ),
//       ),

// SizedBox(
//   height: 10,
// ),

// Divider(
//   color: Colors.black,
//   height: 1,
// ),

// Padding(
//   padding: const EdgeInsets.symmetric(vertical: 10.0),
//   child: Text('Soumettez une photo personnelle', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// ),

// isSelected2
//     ? Center(
//         child: Column(
//           children: [
//             Container(
//               width: MediaQuery.of(context).size.width * 0.3,
//               height: 100,
//               child: Image.file(
//                 Img2!,
//                 fit: BoxFit.fill,
//               ),
//             ),
//             Padding(
//               padding: EdgeInsets.all(5),
//               child: InkWell(
//                 onTap: () {
//                   setState(() {
//                     isSelected2 = false;
//                   });
//                 },
//                 child: Text('Prendre une autre photo', style: TextStyle(color: Colors.blue)),
//               ),
//             )
//           ],
//         ),
//       )
//     : Container(
//         padding: EdgeInsets.all(10),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Column(
//               children: [
//                 ElevatedButton(
//                   onPressed: () {
//                     _pickFromCamera2(); // Prendre une photo avec la caméra
//                   },
//                   child: Icon(
//                     Icons.photo_camera,
//                     size: 40,
//                   ),
//                 ),
//                 Text(
//                   'Appareil photo',
//                   style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
//                 )
//               ],
//             ),
//             SizedBox(width: 20), // Espacement entre les deux boutons
//             Column(
//               children: [
//                 ElevatedButton(
//                   onPressed: () {
//                     _pickFromGallery2(); // Sélectionner une photo depuis la galerie
//                   },
//                   child: Icon(Icons.photo, size: 40),
//                 ),
//                 Text(
//                   'Galerie',
//                   style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
//                 )
//               ],
//             ),
//           ],
//         ),
//       ),

//            // Confirmation
// Padding(
//   padding: const EdgeInsets.symmetric(vertical: 20.0), // Espacement autour de la confirmation
//   child: Row(
//     children: [
//       // Case à cocher avec texte
//       Checkbox(
//         value: isChecked,
//         onChanged: (bool? value) {
//           setState(() {
//             isChecked = value!;
//           });
//         },
//       ),
//       Expanded(
//         child: Text(
//           'Je confirme que mes informations sont correctes',
//           style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
//         ),
//       ),
//     ],
//   ),
// ),

// SizedBox(height: 30), // Espacement entre la confirmation et le bouton

// // Bouton Soumettre
// ElevatedButton(
//   onPressed: submitForm,
//   child: Text('Soumettre', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//   style: ElevatedButton.styleFrom(
//     backgroundColor: Colors.blue.shade600, // Couleur du bouton
//     padding: EdgeInsets.symmetric(horizontal: 50, vertical: 12), // Espacement du texte
//     shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.circular(12), // Coins arrondis du bouton
//     ),
//   ),
// ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// extension on AuthResponse {
//   get error => null;
// }

// extension on PostgrestFilterBuilder {
//   execute() {}
// }

// extension on String {
//   get error => null;
// }


import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart'; // Importer Supabase
import 'package:vision_x/pages_primaires/page_d_acceuil_etudiant.dart'; // Page d'accueil étudiant

class FormulaireEtudiant extends StatefulWidget {
  const FormulaireEtudiant({super.key});

  @override
  State<FormulaireEtudiant> createState() {
    return FormulaireEtudiantState();
  }
}

class FormulaireEtudiantState extends State<FormulaireEtudiant> {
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
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _filiereController = TextEditingController();
  final TextEditingController _telController = TextEditingController();
  final TextEditingController _adresseController = TextEditingController();
  final TextEditingController _numEtudiantController = TextEditingController();
  final TextEditingController _numCNIBController = TextEditingController();

  String? _statut; // Élève ou Étudiant
  String? _genre;

  get fileName_ => null; // M ou F

  // Fonction pour prendre une image avec la caméra
  Future _pickFromCamera1() async {
    final returnedImg = await ImagePicker().pickImage(source: ImageSource.camera);
    if (returnedImg == null) return;

    setState(() {
      isSelected1 = true;
      Img1 = File(returnedImg.path);
    });
  }

  // Fonction pour choisir une image depuis la galerie
  Future _pickFromGallery1() async {
    final returnedImg = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (returnedImg == null) return;

    setState(() {
      isSelected1 = true;
      Img1 = File(returnedImg.path);
    });
  }

  // Fonction pour prendre une image avec la caméra (photo personnelle)
  Future _pickFromCamera2() async {
    final returnedImg = await ImagePicker().pickImage(source: ImageSource.camera);
    if (returnedImg == null) return;

    setState(() {
      isSelected2 = true;
      Img2 = File(returnedImg.path);
    });
  }

  // Fonction pour choisir une image depuis la galerie (photo personnelle)
  Future _pickFromGallery2() async {
    final returnedImg = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (returnedImg == null) return;

    setState(() {
      isSelected2 = true;
      Img2 = File(returnedImg.path);
    });
  }
void submitForm() async {
  final supabase = Supabase.instance.client;

  if (!isChecked) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Veuillez confirmer que les informations sont correctes.')),
    );
    return;
  }

  try {
    final authResponse = await supabase.auth.signUp(
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
    );

    final user = authResponse.user;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors de la création du compte.')),
      );
      return;
    }

    final userId = user.id;

    String? photoCniUrl;
    String? photoPersoUrl;
    List<String> erreurs = [];

    if (Img1 != null) {
      try {
        photoCniUrl = await uploadImage(Img1!, 'photo_cni_$userId', userId);
      } catch (e) {
        erreurs.add("Erreur lors de l'upload de la photo CNI : $e");
      }
    }

    if (Img2 != null) {
      try {
        photoPersoUrl = await uploadImage(Img2!, 'photo_personnelle_$userId', userId);
      } catch (e) {
        erreurs.add("Erreur lors de l'upload de la photo personnelle : $e");
      }
    }

    if (erreurs.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(erreurs.join('\n'))),
      );
      return;
    }

    final insertResponse = await supabase.from('etudiants').insert({
      'user_id': userId,
      'nom': _nomController.text.trim(),
      'prenom': _prenomController.text.trim(),
      'email': _emailController.text.trim(),
      'age': int.tryParse(_ageController.text.trim()) ?? 0,
      'filiere': _filiereController.text.trim(),
      'telephone': _telController.text.trim(),
      'adresse': _adresseController.text.trim(),
      'num_etudiant': _numEtudiantController.text.trim(),
      'num_cnib': _numCNIBController.text.trim(),
      'statut': _statut,
      'genre': _genre,
      'account_type': 'etudiant',
      'photo_cni': photoCniUrl,
      'photo_personnelle': photoPersoUrl,
    });

    if (insertResponse.error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors de l\'enregistrement du profil : ${insertResponse.error!.message}')),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => PageDAcceuilEtudiant()),
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Erreur : $e')),
    );
  }
}

// Fonction uploadImage corrigée :
Future<String> uploadImage(File image, String fileName, String userId) async {
  final supabase = Supabase.instance.client;

  final filePath = 'etudiants/$userId/$fileName.jpg';
  final fileBytes = await image.readAsBytes();

  final response = await supabase.storage
      .from('avatars')
      .uploadBinary(filePath, fileBytes, fileOptions: const FileOptions(upsert: true));

  if (response.isEmpty) {
    throw Exception('Échec de l\'upload de l\'image');
  }

  final publicUrl = supabase.storage.from('avatars').getPublicUrl(filePath);
  return publicUrl;
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Compte Étudiant'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Compte Étudiant', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text('Remplissez les détails ci-dessous pour créer votre compte.'),

            SizedBox(height: 20),

            // Champs du formulaire
            TextField(controller: _nomController, decoration: InputDecoration(labelText: 'Nom')),
            TextField(controller: _prenomController, decoration: InputDecoration(labelText: 'Prénom')),
            Row(
              children: [
                Text('Statut:'),
                Radio(value: 'Élève', groupValue: _statut, onChanged: (value) => setState(() { _statut = value; })),
                Text('Élève'),
                Radio(value: 'Étudiant', groupValue: _statut, onChanged: (value) => setState(() { _statut = value; })),
                Text('Étudiant'),
              ],
            ),
            Row(
              children: [
                Text('Genre:'),
                Radio(value: 'M', groupValue: _genre, onChanged: (value) => setState(() { _genre = value; })),
                Text('M'),
                Radio(value: 'F', groupValue: _genre, onChanged: (value) => setState(() { _genre = value; })),
                Text('F'),
              ],
            ),
            TextField(controller: _emailController, decoration: InputDecoration(labelText: 'Email')),
            TextField(controller: _passwordController, obscureText: true, decoration: InputDecoration(labelText: 'Mot de passe')),
            TextField(controller: _ageController, decoration: InputDecoration(labelText: 'Âge')),
            TextField(controller: _filiereController, decoration: InputDecoration(labelText: 'Filière/Spécialité')),
            TextField(controller: _telController, decoration: InputDecoration(labelText: 'Numéro de téléphone')),
            TextField(controller: _adresseController, decoration: InputDecoration(labelText: 'Adresse résidentielle')),
            TextField(controller: _numEtudiantController, decoration: InputDecoration(labelText: 'Numéro étudiant/scolaire')),
            TextField(controller: _numCNIBController, decoration: InputDecoration(labelText: 'Numéro CNIB')),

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
                child: Text('Prendre une autre photo', style: TextStyle(color: Colors.blue)),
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
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                )
              ],
            ),
            SizedBox(width: 20), // Espacement entre les deux boutons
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
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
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
  child: Text('Soumettez une photo personnelle', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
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
                child: Text('Prendre une autre photo', style: TextStyle(color: Colors.blue)),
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
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                )
              ],
            ),
            SizedBox(width: 20), // Espacement entre les deux boutons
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
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                )
              ],
            ),
          ],
        ),
      ),

           // Confirmation
Padding(
  padding: const EdgeInsets.symmetric(vertical: 20.0), // Espacement autour de la confirmation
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
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
    ],
  ),
),

SizedBox(height: 30), // Espacement entre la confirmation et le bouton

// Bouton Soumettre
ElevatedButton(
  onPressed: submitForm,
  child: Text('Soumettre', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.blue.shade600, // Couleur du bouton
    padding: EdgeInsets.symmetric(horizontal: 50, vertical: 12), // Espacement du texte
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12), // Coins arrondis du bouton
    ),
  ),
),
          ],
        ),
      ),
    );
  }
}

extension on AuthResponse {
  get error => null;
}

extension on PostgrestFilterBuilder {
  execute() {}
}

extension on String {
  get error => null;
}
