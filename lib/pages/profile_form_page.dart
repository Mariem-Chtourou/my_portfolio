import 'package:flutter/material.dart';

import '../models/portfolio.dart';

class ProfileFormPage extends StatefulWidget {
  final Portfolio portfolio;

  const ProfileFormPage({super.key, required this.portfolio});

  @override
  State<ProfileFormPage> createState() => _ProfileFormPageState();
}

class _ProfileFormPageState extends State<ProfileFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _specialityController = TextEditingController();
  final _schoolController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _bioController = TextEditingController();
  final _githubController = TextEditingController();
  String _selectedLevel = '1ère année Licence';

  final List<String> _levels = [
    '1ère année Licence',
    '2ème année Licence',
    '3ème année Licence',
    '1ère année Master',
    '2ème année Master',
    'Cycle ingénieur',
  ];

  @override
  void initState() {
    super.initState();
    // Pré-remplir les champs avec les valeurs actuelles
    final p = widget.portfolio;
    _nameController.text = p.fullName;
    _specialityController.text = p.speciality;
    _schoolController.text = p.school;
    _emailController.text = p.email;
    _phoneController.text = p.phone;
    _bioController.text = p.bio;
    _githubController.text = p.githubUsername;
    if (_levels.contains(p.level)) {
      _selectedLevel = p.level;
    } else if (p.level.isNotEmpty) {
      _levels.add(p.level);
      _selectedLevel = p.level;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _specialityController.dispose();
    _schoolController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    _githubController.dispose();
    super.dispose();
  }

  String? _required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Ce champ est obligatoire';
    }
    return null;
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final p = widget.portfolio;
    p.fullName = _nameController.text.trim();
    p.speciality = _specialityController.text.trim();
    p.level = _selectedLevel;
    p.school = _schoolController.text.trim();
    p.email = _emailController.text.trim();
    p.phone = _phoneController.text.trim();
    p.bio = _bioController.text.trim();
    p.githubUsername = _githubController.text.trim();

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modifier le profil')),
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
                  labelText: 'Nom et prénom',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
                validator: _required,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _specialityController,
                decoration: const InputDecoration(
                  labelText: 'Filière',
                  prefixIcon: Icon(Icons.menu_book_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: _required,
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                initialValue: _selectedLevel,
                decoration: const InputDecoration(
                  labelText: 'Niveau',
                  prefixIcon: Icon(Icons.stairs_outlined),
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final level in _levels)
                    DropdownMenuItem(value: level, child: Text(level)),
                ],
                onChanged: (value) {
                  _selectedLevel = value ?? _selectedLevel;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _schoolController,
                decoration: const InputDecoration(
                  labelText: 'Établissement',
                  prefixIcon: Icon(Icons.account_balance_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: _required,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'E-mail',
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ce champ est obligatoire';
                  }
                  if (!value.contains('@') || !value.contains('.')) {
                    return 'E-mail invalide';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Téléphone',
                  prefixIcon: Icon(Icons.phone_outlined),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _githubController,
                decoration: const InputDecoration(
                  labelText: 'Nom d’utilisateur GitHub',
                  helperText:
                      'Utilisé pour afficher vos dépôts (onglet GitHub)',
                  prefixIcon: Icon(Icons.code),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value != null && value.trim().contains(' ')) {
                    return 'Pas d’espace dans un nom GitHub';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _bioController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Présentation',
                  prefixIcon: Icon(Icons.notes),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: _save,
                      child: const Text('Enregistrer'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text('Annuler'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
