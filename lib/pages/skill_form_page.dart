import 'package:flutter/material.dart';

import '../models/skill.dart';

// Formulaire d'ajout (skill == null) ou de modification d'une compétence
class SkillFormPage extends StatefulWidget {
  final Skill? skill;

  const SkillFormPage({super.key, this.skill});

  @override
  State<SkillFormPage> createState() => _SkillFormPageState();
}

class _SkillFormPageState extends State<SkillFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  String _selectedLevel = 'Débutant';

  @override
  void initState() {
    super.initState();
    if (widget.skill != null) {
      _nameController.text = widget.skill!.name;
      _selectedLevel = widget.skill!.level;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isEdit = widget.skill != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Modifier la compétence' : 'Nouvelle compétence'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Compétence',
                  prefixIcon: Icon(Icons.star_outline),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nom obligatoire';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              const Text(
                'Niveau',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              RadioGroup<String>(
                groupValue: _selectedLevel,
                onChanged: (value) {
                  if (value == null) return;
                  setState(() {
                    _selectedLevel = value;
                  });
                },
                child: const Column(
                  children: [
                    RadioListTile<String>(
                      title: Text('Débutant'),
                      value: 'Débutant',
                    ),
                    RadioListTile<String>(
                      title: Text('Intermédiaire'),
                      value: 'Intermédiaire',
                    ),
                    RadioListTile<String>(
                      title: Text('Avancé'),
                      value: 'Avancé',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.pop(
                      context,
                      Skill(
                        name: _nameController.text.trim(),
                        level: _selectedLevel,
                      ),
                    );
                  }
                },
                child: const Text('Valider'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
