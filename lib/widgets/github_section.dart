import 'package:flutter/material.dart';

import '../models/github_repo.dart';
import '../models/portfolio.dart';
import '../models/project.dart';
import '../services/api_service.dart';
import 'confirm_dialog.dart';

// Données venant d'un service externe (API REST GitHub)
class GithubSection extends StatefulWidget {
  final Portfolio portfolio;
  final VoidCallback onChanged;

  const GithubSection({
    super.key,
    required this.portfolio,
    required this.onChanged,
  });

  @override
  State<GithubSection> createState() => _GithubSectionState();
}

class _GithubSectionState extends State<GithubSection> {
  List<GithubRepo> _repos = [];
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadRepos();
  }

  Future<void> _loadRepos() async {
    final username = widget.portfolio.githubUsername.trim();
    if (username.isEmpty) return;

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final repos = await ApiService.fetchRepos(username);
      setState(() {
        _repos = repos;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _loading = false;
      });
    }
  }

  bool _alreadyImported(GithubRepo repo) {
    return widget.portfolio.projects.any((p) => p.title == repo.name);
  }

  // Transformer un dépôt GitHub en projet du portfolio
  void _importRepo(GithubRepo repo) {
    widget.portfolio.projects.add(
      Project(
        title: repo.name,
        description: repo.description.isEmpty
            ? 'Projet importé depuis GitHub'
            : repo.description,
        technologies: repo.language,
        year: repo.updatedAt.length >= 4 ? repo.updatedAt.substring(0, 4) : '',
        link: repo.url,
      ),
    );
    widget.onChanged();
    showSuccess(context, '${repo.name} ajouté à vos projets');
  }

  @override
  Widget build(BuildContext context) {
    final username = widget.portfolio.githubUsername.trim();

    if (username.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.cloud_off, size: 60, color: Colors.grey),
              SizedBox(height: 12),
              Text(
                'Aucun compte GitHub renseigné.\n'
                'Ajoutez votre nom d’utilisateur GitHub dans « Modifier le profil ».',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 60, color: Colors.red),
              const SizedBox(height: 12),
              Text(_error!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _loadRepos,
                child: const Text('Réessayer'),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.code, color: Colors.indigo),
          title: Text('Dépôts publics de $username'),
          subtitle: Text('${_repos.length} dépôts trouvés'),
          trailing: IconButton(
            tooltip: 'Actualiser',
            icon: const Icon(Icons.refresh),
            onPressed: _loadRepos,
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _repos.length,
            itemBuilder: (context, index) {
              final repo = _repos[index];
              final imported = _alreadyImported(repo);
              return Card(
                child: ListTile(
                  title: Text(
                    repo.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${repo.description.isEmpty ? 'Pas de description' : repo.description}\n'
                    '${repo.language} - ⭐ ${repo.stars}',
                  ),
                  isThreeLine: true,
                  trailing: IconButton(
                    tooltip: imported
                        ? 'Déjà dans mes projets'
                        : 'Ajouter à mes projets',
                    icon: Icon(
                      imported ? Icons.check_circle : Icons.add_circle_outline,
                      color: imported ? Colors.green : Colors.indigo,
                    ),
                    onPressed: imported ? null : () => _importRepo(repo),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
