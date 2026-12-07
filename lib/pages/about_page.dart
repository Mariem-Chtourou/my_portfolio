import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('À propos')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'MyPortfolio',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('Projet du module Développement Mobile (Flutter).'),
            SizedBox(height: 20),
            ListTile(
              leading: Icon(Icons.save_outlined, color: Colors.indigo),
              title: Text('Données conservées'),
              subtitle: Text('SharedPreferences + JSON (toJson / fromJson)'),
            ),
            ListTile(
              leading: Icon(Icons.cloud_outlined, color: Colors.indigo),
              title: Text('API REST'),
              subtitle: Text('API publique GitHub avec le package http'),
            ),
            ListTile(
              leading: Icon(Icons.alt_route, color: Colors.indigo),
              title: Text('Navigation'),
              subtitle: Text(
                'Drawer, Navigator.push / pop, BottomNavigationBar',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
