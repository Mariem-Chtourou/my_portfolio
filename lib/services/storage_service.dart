import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/portfolio.dart';
import '../models/project.dart';
import '../models/skill.dart';

// Conservation des données après la fermeture de l'application.
// Le portfolio est transformé en JSON (toJson) puis enregistré
// dans SharedPreferences. Au démarrage, on relit ce JSON (fromJson).
class StorageService {
  static const String storageKey = 'portfolio';

  // Ancienne clé (version binôme) : une liste de deux portfolios.
  static const String oldStorageKey = 'portfolios';

  static Future<Portfolio> loadPortfolio() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(storageKey);

    if (data == null) {
      // Ancienne sauvegarde : on récupère le premier portfolio (le mien).
      final String? oldData = prefs.getString(oldStorageKey);
      if (oldData != null) {
        final List<dynamic> list = jsonDecode(oldData);
        await prefs.remove(oldStorageKey);
        if (list.isNotEmpty) {
          final portfolio = Portfolio.fromJson(list.first);
          await savePortfolio(portfolio);
          return portfolio;
        }
      }
      // Premier lancement : on part des données par défaut.
      return defaultPortfolio();
    }

    return Portfolio.fromJson(jsonDecode(data));
  }

  static Future<void> savePortfolio(Portfolio portfolio) async {
    final prefs = await SharedPreferences.getInstance();
    final String data = jsonEncode(portfolio.toJson());
    await prefs.setString(storageKey, data);
  }

  static Future<void> reset() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(storageKey);
  }

  // Données de départ : à remplacer par les vraies informations de l'étudiant
  // (directement ici ou depuis l'application avec le bouton Modifier).
  static Portfolio defaultPortfolio() {
    return Portfolio(
      fullName: 'Votre Nom',
      speciality: 'Génie logiciel',
      level: '3ème année Licence',
      school: 'Institut Supérieur d’Informatique',
      email: 'votre@email.com',
      phone: '+216 00 000 000',
      bio: 'Passionné(e) par le développement mobile et les interfaces modernes.',
      githubUsername: '',
      skills: [
        Skill(name: 'Flutter / Dart', level: 'Intermédiaire'),
        Skill(name: 'Java', level: 'Avancé'),
        Skill(name: 'HTML / CSS', level: 'Avancé'),
      ],
      projects: [
        Project(
          title: 'Calculateur de moyenne',
          description:
              'Application Flutter qui calcule la moyenne selon deux modes.',
          technologies: 'Flutter, Dart',
          year: '2026',
        ),
        Project(
          title: 'HomeControl',
          description: 'Tableau de bord de maison connectée réalisé en Flutter.',
          technologies: 'Flutter, Dart',
          year: '2026',
        ),
      ],
    );
  }
}
