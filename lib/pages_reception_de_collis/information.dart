import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:vision_x/pages_du_passager/liste_de_conducteur.dart';
import 'package:vision_x/pages_reception_de_collis/collis_prepayer.dart';

class Information extends StatefulWidget {
  const Information({super.key});

  @override
  State<Information> createState() {
    return Informationstate();
  }
}

class Informationstate extends State<Information> {
  int _currentStep = 0;
  String _packageName = '';
  String? _imagePath;
  String? _deliveryMode;
  double? _price;
  double? _weight;
  int? _quantity;
  bool _isChecked = false;
  bool _isPrepaid = false;  // État pour savoir si le colis est prépayé

  // Fonction pour prendre une photo
  Future<void> _takePhoto() async {
    final ImagePicker picker = ImagePicker();
    final pickedFile = await picker.getImage(source: ImageSource.camera);

    if (pickedFile != null) {
      setState(() {
        _imagePath = pickedFile.path;
      });
    }
  }

  // Fonction pour choisir une photo depuis la galerie
  Future<void> _pickFromGallery() async {
    final ImagePicker picker = ImagePicker();
    final pickedFile = await picker.getImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _imagePath = pickedFile.path;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Expédition Futuriste', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          // Switch pour savoir si le colis est prépayé
          SwitchListTile(
            title: Text("Le colis est déjà payé"),
            value: _isPrepaid,
            onChanged: (bool value) {
              setState(() {
                _isPrepaid = value;
              });
            },
          ),
          if (_isPrepaid)
            ElevatedButton(
              onPressed: () {
                // Redirige vers la page d'informations sur l'expéditeur
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CollisPrepayer(),
                  ),
                );
              },
              child: Text("Voir les informations de l'expéditeur"),
            ),
          if (!_isPrepaid)
            Stepper(
              currentStep: _currentStep,
              onStepContinue: () {
                if (_currentStep < 3) {
                  setState(() => _currentStep++);
                } else {
                  _submitForm(context);  // Soumettre le formulaire
                }
              },
              onStepCancel: () {
                if (_currentStep > 0) setState(() => _currentStep--);
              },
              steps: _buildSteps(),
              controlsBuilder: (context, details) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (_currentStep > 0)
                        ElevatedButton(
                          onPressed: details.onStepCancel,
                          child: Text('Retour'),
                          style: _buttonStyle(),
                        ),
                      ElevatedButton(
                        onPressed: details.onStepContinue,
                        child: Text(_currentStep == 3 ? 'Valider' : 'Suivant'),
                        style: _buttonStyle(),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  List<Step> _buildSteps() {
    return [
      Step(
        title: Text('Colis'),
        content: Column(
          children: [
            _buildGlassTextField(
              label: 'Nom du colis',
              icon: Icons.card_giftcard,
              onChanged: (value) => _packageName = value,
            ),
            SizedBox(height: 15),
            _buildGlassButton(
              text: 'Prendre une photo',
              icon: Icons.camera_alt,
              onPressed: _takePhoto,
            ),
            _buildGlassButton(
              text: 'Choisir depuis la galerie',
              icon: Icons.photo_album,
              onPressed: _pickFromGallery,
            ),
            if (_imagePath != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Image.file(File(_imagePath!)),
              ),
          ],
        ),
      ),
      Step(
        title: Text('Expéditeur & Destinataire'),
        content: Column(
          children: [
            _buildGlassTextField(label: 'Nom de l\'expéditeur', icon: Icons.person, onChanged: (value) {}),
            _buildGlassTextField(label: 'Nom du destinataire', icon: Icons.person_outline, onChanged: (value) {}),
          ],
        ),
      ),
      Step(
        title: Text('Livraison'),
        content: Column(
          children: [
            _buildGlassDropdown(
              label: 'Mode de livraison',
              icon: Icons.local_shipping,
              items: ['Express', 'Standard', 'Économique'],
              onChanged: (value) {
                setState(() {
                  _deliveryMode = value;
                });
              },
            ),
            _buildGlassTextField(
              label: 'Prix du produit',
              icon: Icons.attach_money,
              onChanged: (value) {
                setState(() {
                  _price = double.tryParse(value);
                });
              },
            ),
            _buildGlassTextField(
              label: 'Poids (kg) (facultatif)',
              icon: Icons.scale,
              onChanged: (value) {
                setState(() {
                  _weight = double.tryParse(value);
                });
              },
            ),
            _buildGlassTextField(
              label: 'Nombre d\'articles (facultatif)',
              icon: Icons.exposure_plus_1,
              onChanged: (value) {
                setState(() {
                  _quantity = int.tryParse(value);
                });
              },
            ),
          ],
        ),
      ),
      Step(
        title: Text('Confirmation'),
        content: Column(
          children: [
            Row(
              children: [
                Checkbox(
                  value: _isChecked,
                  onChanged: (bool? value) {
                    setState(() {
                      _isChecked = value!;
                    });
                  },
                ),
                Text('Je confirme que mes informations sont correctes'),
              ],
            ),
          ],
        ),
      ),
    ];
  }

  void _submitForm(BuildContext context) {
    // Soumission du formulaire et redirection vers la liste des livreurs
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Expédition enregistrée avec succès !')),
    );
    // Naviguer vers la page ListeDeConducteur
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ListeDeConducteur()),  // Navigation vers la page des livreurs
    );
  }

  Widget _buildGlassTextField({required String label, required IconData icon, required Function(String) onChanged}) {
    return TextField(
      onChanged: onChanged,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.blueAccent),
        filled: true,
        fillColor: Colors.white10.withOpacity(0.1),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }

  Widget _buildGlassDropdown({required String label, required IconData icon, required List<String> items, required Function(String?) onChanged}) {
    return DropdownButtonFormField<String>(
      onChanged: onChanged,
      dropdownColor: Colors.black,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.blueAccent),
        filled: true,
        fillColor: Colors.white10.withOpacity(0.1),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),
      items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
    );
  }

  Widget _buildGlassButton({required String text, required IconData icon, required VoidCallback onPressed}) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: Colors.white),
      label: Text(text),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
    );
  }

  // Style des boutons
  ButtonStyle _buttonStyle() {
    return ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      backgroundColor: Colors.blueAccent,
    );
  }
}
