import 'package:flutter/material.dart';

import '../models/portfolio.dart';
import '../models/skill.dart';
import '../pages/skill_form_page.dart';
import 'confirm_dialog.dart';

class SkillsSection extends StatelessWidget {
  final Portfolio portfolio;
  final VoidCallback onChanged;

  const SkillsSection({
    super.key,
    required this.portfolio,
    required this.onChanged,
  });

  // Débutant = 1/3, Intermédiaire = 2/3, Avancé = 3/3
  double _levelValue(String level) {
    if (level == 'Avancé') return 1.0;
    if (level == 'Intermédiaire') return 0.66;
    return 0.33;
  }

  // Ajout (skill == null) ou modification (skill != null)
  void _openForm(BuildContext context, {Skill? skill}) async {
    final Skill? result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SkillFormPage(skill: skill)),
    );
    if (result == null) return;

    if (skill == null) {
      portfolio.skills.add(result);
    } else {
      skill.name = result.name;
      skill.level = result.level;
    }
    onChanged();
    if (context.mounted) {
      showSuccess(
        context,
        skill == null ? 'Compétence ajoutée' : 'Compétence modifiée',
      );
    }
  }

  void _delete(BuildContext context, Skill skill) async {
    if (await confirmDelete(context, skill.name)) {
      portfolio.skills.remove(skill);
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
              label: const Text('Ajouter une compétence'),
            ),
          ),
        ),
        Expanded(
          child: portfolio.skills.isEmpty
              ? const Center(child: Text('Aucune compétence pour le moment'))
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: portfolio.skills.length,
                  itemBuilder: (context, index) {
                    final skill = portfolio.skills[index];
                    return Card(
                      child: ListTile(
                        leading: const CircleAvatar(
                          child: Icon(Icons.star_outline),
                        ),
                        title: Text(
                          skill.name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 6),
                            LinearProgressIndicator(
                              value: _levelValue(skill.level),
                              color: Colors.indigo,
                            ),
                            const SizedBox(height: 4),
                            Text(skill.level),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: 'Modifier',
                              icon: const Icon(Icons.edit_outlined),
                              onPressed: () => _openForm(context, skill: skill),
                            ),
                            IconButton(
                              tooltip: 'Supprimer',
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                              ),
                              onPressed: () => _delete(context, skill),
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
