import 'package:flutter/material.dart';
import 'package:vision_x/pages_du_conducteur/fin_mission_page.dart';


class TrajetEnCoursPage extends StatelessWidget {
  final Map<String, String> missionData;

  TrajetEnCoursPage({required this.missionData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Trajet en cours"),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Placeholder pour carte
            Container(
              height: 250,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey[300],
              ),
              child: Center(
                child: Text(
                  "🗺️ Carte du trajet (à intégrer plus tard)",
                  style: TextStyle(color: Colors.black54),
                ),
              ),
            ),
            SizedBox(height: 20),
            // Informations
            Text("🚚 Trajet de ${missionData["destination"]} à votre destination finale.",
                style: TextStyle(fontSize: 16)),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => FinMissionPage()),
                );
              },
              child: Text("Terminer la mission"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}