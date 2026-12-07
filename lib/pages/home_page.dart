import 'package:flutter/material.dart';

import '../models/portfolio.dart';
import '../services/storage_service.dart';
import '../widgets/portfolio_card.dart';
import 'about_page.dart';
import 'portfolio_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Portfolio? _portfolio;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  // Lecture des données enregistrées
  Future<void> _loadData() async {
    final data = await StorageService.loadPortfolio();
    setState(() {
      _portfolio = data;
      _loading = false;
    });
  }

  // Callback appelé à chaque ajout / modification / suppression
  Future<void> _saveData() async {
    setState(() {});
    await StorageService.savePortfolio(_portfolio!);
  }

  void _openPortfolio(Portfolio portfolio) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PortfolioPage(
          portfolio: portfolio,
          onChanged: _saveData,
        ),
      ),
    );
    setState(() {}); // rafraîchir les compteurs au retour
  }

  Future<void> _resetData() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Réinitialiser'),
        content: const Text(
            'Supprimer toutes les modifications et revenir aux données de départ ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Réinitialiser'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await StorageService.reset();
      await _loadData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MyPortfolio'),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.indigo),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.badge_outlined, color: Colors.white, size: 40),
                  SizedBox(height: 10),
                  Text(
                    'MyPortfolio',
                    style: TextStyle(color: Colors.white, fontSize: 22),
                  ),
                  Text(
                    'Mon portfolio étudiant',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: const Text('Accueil'),
              onTap: () => Navigator.pop(context),
            ),
            if (_portfolio != null)
              ListTile(
                leading: const Icon(Icons.person_outline),
                title: const Text('Mon portfolio'),
                onTap: () {
                  Navigator.pop(context);
                  _openPortfolio(_portfolio!);
                },
              ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.restart_alt),
              title: const Text('Réinitialiser les données'),
              onTap: () {
                Navigator.pop(context);
                _resetData();
              },
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('À propos'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutPage()),
                );
              },
            ),
          ],
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        color: Colors.indigo,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Bienvenue',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Découvrez mon parcours, mes compétences '
                            'et mes projets.',
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Mon portfolio',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    PortfolioCard(
                      portfolio: _portfolio!,
                      onTap: () => _openPortfolio(_portfolio!),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
