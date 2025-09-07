import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:vision_x/pages_primaires/login_Screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://wwkrvmpkjsuwvdwjxrle.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Ind3a3J2bXBranN1d3Zkd2p4cmxlIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTIzMTgwMzUsImV4cCI6MjA2Nzg5NDAzNX0.CVI-DQMa9ohjl3q5MblMeHbpyTNR5XCPizDLvTysVSY',
    authOptions: const FlutterAuthClientOptions(
      authFlowType: AuthFlowType.pkce,
    ),
    realtimeClientOptions: const RealtimeClientOptions(
      logLevel: RealtimeLogLevel.info,
    ),
    storageOptions: const StorageClientOptions(
      retryAttempts: 10,
    ),
  );
  runApp(VisionXApp());
}

class VisionXApp extends StatelessWidget {
  const VisionXApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:vision_x/pages_primaires/login_Screen.dart';
// void main() {{
//   //// Pas besoin d'initialisation asynchrone sans Supabase
//   runApp(VisionXApp());
// }}

// class VisionXApp extends StatelessWidget {
//   const VisionXApp({super.key});

//   @override
//   Widget build(BuildContext context) {{
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: LoginScreen(),
//     );
//   }}
// }