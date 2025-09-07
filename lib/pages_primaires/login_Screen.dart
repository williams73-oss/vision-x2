
import 'package:flutter/material.dart';
import 'package:vision_x/pages_primaires/page_d_acceuil_etudiant.dart';
import 'package:vision_x/pages_primaires/page_d_acceuil_pro.dart';
import 'package:vision_x/pages_primaires/choix_de_compte.dart';
class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _isPasswordVisible = false;
  String _errorMessage = '';

  Future<void> _login() async {
    setState(() => _isLoading = true);

    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      setState(() {
        _errorMessage = 'Veuillez remplir tous les champs.';
        _isLoading = false;
      });
      return;
    }

    //// Simulation locale de connexion
    if (password == "123456") {
      if (email.contains("etudiant")) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => PageDAcceuilEtudiant()),
        );
      }
       else if (email.contains("pro")) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => PageDAcceuilPro()),
        );
      }
       else {
        setState(() {
          _errorMessage = "Type de compte inconnu dans l'email.";
        });
      }
    }
      else {
      setState(() {
        _errorMessage = "Mot de passe incorrect.";
      });
    }

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black87, Colors.black54, Colors.black87],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage('assets/images.jpg'),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "VISION-X\nBURKINA FASO",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 30),

                  TextField(
                    controller: _emailController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Email',
                      hintStyle: const TextStyle(color: Colors.white70),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.2),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30)),
                      prefixIcon: const Icon(Icons.email, color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 20),

                  TextField(
                    controller: _passwordController,
                    obscureText: !_isPasswordVisible,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Mot de passe',
                      hintStyle: const TextStyle(color: Colors.white70),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.2),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30)),
                      prefixIcon: const Icon(Icons.lock, color: Colors.white),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: Colors.white70,
                        ),
                        onPressed: () {
                          setState(() {
                            _isPasswordVisible = !_isPasswordVisible;
                          });
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),

                  if (_errorMessage.isNotEmpty)
                    Text(
                      _errorMessage,
                      style: const TextStyle(color: Colors.red),
                    ),

                  GestureDetector(
                    onTap: () {},
                    child: const Text(
                      "Mot de passe oublié ?",
                      style: TextStyle(
                        color: Colors.blueAccent,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: _isLoading ? null :_login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text("Se connecter"),
                  ),
                  const SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Pas de compte ? ",
                        style: TextStyle(color: Colors.white),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => ChoixDeCompte()),
                          );
                        },
                        child: const Text(
                          "Créer un compte",
                          style: TextStyle(
                            color: Colors.blueAccent,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:vision_x/pages_primaires/choix_de_compte.dart';
// import 'package:vision_x/pages_primaires/page_d_acceuil_etudiant.dart';
// import 'package:vision_x/pages_primaires/page_d_acceuil_pro.dart';

// class LoginScreen extends StatefulWidget {
//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   bool _isLoading = false;
//   bool _isPasswordVisible = false;
//   String _errorMessage = '';

//   Future<void> _login() async {
//     setState(() => _isLoading = true);
//     final email = _emailController.text.trim();
//     final password = _passwordController.text.trim();

//     if (email.isEmpty || password.isEmpty) {
//       setState(() {
//         _errorMessage = 'Veuillez remplir tous les champs.';
//         _isLoading = false;
//       });
//       return;
//     }

//     try {
//       final response = await Supabase.instance.client.auth.signInWithPassword(
//         email: email,
//         password: password,
//       );

//       final user = response.user;
//       if (user == null) {
//         setState(() {
//           _errorMessage = 'Échec de l’authentification. Vérifiez vos identifiants.';
//           _isLoading = false;
//         });
//         return;
//       }

//       // Chercher dans la table étudiants
//       final etudiants = await Supabase.instance.client
//           .from('etudiants')
//           .select()
//           .eq('user_id', user.id)
//           .maybeSingle();

//     if (etudiants != null) {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => PageDAcceuilEtudiant()),
//         );
//         return;
//       }
//       // Chercher dans la table professionnels
//       final pro = await Supabase.instance.client
//           .from('professionnels')
//           .select()
//           .eq('user_id', user.id)
//           .maybeSingle();

//       if (pro != null) {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => PageDAcceuilPro()),
//         );
//         return;
//       }

//       // Aucun compte trouvé
//       setState(() {
//         _errorMessage = 'Compte introuvable dans les tables étudiants ou professionnels.';
//       });
//     } catch (error) {
//       setState(() {
//         _errorMessage = 'Erreur : ${error.toString()}';
//       });
//     } finally {
//       setState(() => _isLoading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           Container(
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Colors.black87, Colors.black54, Colors.black87],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//           ),
//           Center(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(24.0),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const CircleAvatar(
//                     radius: 50,
//                     backgroundImage: AssetImage('assets/images.jpg'),
//                   ),
//                   const SizedBox(height: 20),
//                   const Text(
//                     "VISION-X\nBURKINA FASO",
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       fontSize: 28,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                   const SizedBox(height: 30),
//                   TextField(
//                     controller: _emailController,
//                     style: const TextStyle(color: Colors.white),
//                     decoration: InputDecoration(
//                       hintText: 'Email',
// hintStyle: const TextStyle(color: Colors.white70),
//                       filled: true,
//                       fillColor: Colors.white.withOpacity(0.2),
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(30)),
//                       prefixIcon: const Icon(Icons.email, color: Colors.white),
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   TextField(
//                     controller: _passwordController,
//                     obscureText: !_isPasswordVisible,
//                     style: const TextStyle(color: Colors.white),
//                     decoration: InputDecoration(
//                       hintText: 'Mot de passe',
//                       hintStyle: const TextStyle(color: Colors.white70),
//                       filled: true,
//                       fillColor: Colors.white.withOpacity(0.2),
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(30)),
//                       prefixIcon: const Icon(Icons.lock, color: Colors.white),
//                       suffixIcon: IconButton(
//                         icon: Icon(
//                           _isPasswordVisible
//                               ? Icons.visibility
//                               : Icons.visibility_off,
//                           color: Colors.white70,
//                         ),
//                         onPressed: () {
//                           setState(() {
//                             _isPasswordVisible = !_isPasswordVisible;
//                           });
//                         },
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   if (_errorMessage.isNotEmpty)
//                     Text(
//                       _errorMessage,
//                       style: const TextStyle(color: Colors.red),
//                     ),
//                   GestureDetector(
//                     onTap: () {
//                       // Ici, tu peux gérer mot de passe oublié si besoin
//                     },
//                     child: const Text(
//                       "Mot de passe oublié ?",
//                       style: TextStyle(
//                         color: Colors.blueAccent,
//                         decoration: TextDecoration.underline,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   ElevatedButton(
//                     onPressed: _isLoading ? null : _login,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blue,
//                       minimumSize: const Size(double.infinity, 50),
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(30)),
//                     ),
//                     child: _isLoading
//                         ? const CircularProgressIndicator(color: Colors.white)
//                         : const Text("Se connecter"),
//                   ),
//                   const SizedBox(height: 10),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       const Text(
//                         "Pas de compte ? ",
//                         style: TextStyle(color: Colors.white),
//                       ),
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (context) => ChoixDeCompte()),
//                           );
//                         },
//                         child: const Text(
//                           "Créer un compte",
//                           style: TextStyle(
//                             color: Colors.blueAccent,
//                             decoration: TextDecoration.underline,
//                           ),
//                         ),
//                       ),
//                     ],
// ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }