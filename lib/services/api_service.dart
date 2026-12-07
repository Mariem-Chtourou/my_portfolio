import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/github_repo.dart';

// Intégration d'un service externe : l'API REST publique de GitHub.
// GET https://api.github.com/users/{username}/repos
class ApiService {
  static const String apiBaseUrl = 'https://api.github.com';

  // client peut être remplacé dans les tests.
  static http.Client client = http.Client();

  static Future<List<GithubRepo>> fetchRepos(String username) async {
    final url = Uri.parse('$apiBaseUrl/users/$username/repos?sort=updated');
    final response = await client.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((r) => GithubRepo.fromJson(r)).toList();
    } else if (response.statusCode == 404) {
      throw Exception('Utilisateur GitHub introuvable');
    } else {
      throw Exception('Erreur du serveur (${response.statusCode})');
    }
  }
}
