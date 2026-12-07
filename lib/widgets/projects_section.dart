import 'package:flutter/material.dart';

import '../models/portfolio.dart';
import '../models/project.dart';
import '../pages/project_form_page.dart';
import 'confirm_dialog.dart';

class ProjectsSection extends StatelessWidget {
  final Portfolio portfolio;
  final VoidCallback onChanged;

  const ProjectsSection({
    super.key,
    required this.portfolio,
    required this.onChanged,
  });

  void _openForm(BuildContext context, {Project? project}) async {
    final Project? result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProjectFormPage(project: project),
      ),
    );
    if (result == null) return;

    if (project == null) {
      portfolio.projects.add(result);
    } else {
      project.title = result.title;
      project.description = result.description;
      project.technologies = result.technologies;
      project.year = result.year;
      project.link = result.link;
    }
    onChanged();
    if (context.mounted) {
      showSuccess(
        context,
        project == null ? 'Projet ajouté' : 'Projet modifié',
      );
    }
  }

  void _delete(BuildContext context, Project project) async {
    if (await confirmDelete(context, project.title)) {
      portfolio.projects.remove(project);
      onChanged();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
              ),
              onPressed: () => _openForm(context),
              icon: const Icon(Icons.add),
              label: const Text('Ajouter un projet'),
            ),
          ),
        ),
        Expanded(
          child: portfolio.projects.isEmpty
              ? const Center(child: Text('Aucun projet pour le moment'))
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: portfolio.projects.length,
                  itemBuilder: (context, index) {
                    final project = portfolio.projects[index];
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.work_outline,
                                  color: Colors.indigo,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    project.title,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  project.year,
                                  style: const TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(project.description),
                            const SizedBox(height: 10),
                            // Wrap : une puce par technologie
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: [
                                for (final tech in project.technologies.split(
                                  ',',
                                ))
                                  if (tech.trim().isNotEmpty)
                                    Chip(label: Text(tech.trim())),
                              ],
                            ),
                            if (project.link.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Row(
                                  children: [
                                    const Icon(Icons.link, size: 18),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: SelectableText(
                                        project.link,
                                        style: const TextStyle(
                                          color: Colors.indigo,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton.icon(
                                  onPressed: () =>
                                      _openForm(context, project: project),
                                  icon: const Icon(Icons.edit_outlined),
                                  label: const Text('Modifier'),
                                ),
                                TextButton.icon(
                                  onPressed: () => _delete(context, project),
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                  ),
                                  label: const Text(
                                    'Supprimer',
                                    style: TextStyle(color: Colors.red),
                                  ),
                                ),
                              ],
                            ),
                          ],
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
