import 'package:flutter/material.dart';

import '../models/portfolio.dart';
import '../pages/profile_form_page.dart';
import 'confirm_dialog.dart';
import 'info_tile.dart';
import 'section_title.dart';
import 'stat_card.dart';

class ProfileSection extends StatelessWidget {
  final Portfolio portfolio;
  final VoidCallback onChanged;

  const ProfileSection({
    super.key,
    required this.portfolio,
    required this.onChanged,
  });

  void _editProfile(BuildContext context) async {
    final bool? saved = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProfileFormPage(portfolio: portfolio),
      ),
    );
    if (saved == true) {
      onChanged();
      if (context.mounted) showSuccess(context, 'Profil mis à jour');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // En-tête : Stack pour superposer le badge "Étudiant"
          Stack(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.indigo,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.white,
                      child: Text(
                        portfolio.initials,
                        style: const TextStyle(
                          fontSize: 28,
                          color: Colors.indigo,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      portfolio.fullName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      portfolio.speciality,
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const Positioned(
                top: 14,
                right: 14,
                child: Icon(Icons.school, color: Colors.amber, size: 30),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(portfolio.bio, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  value: '${portfolio.skills.length}',
                  label: 'Compétences',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: StatCard(
                  value: '${portfolio.projects.length}',
                  label: 'Projets',
                ),
              ),
            ],
          ),
          const SectionTitle(title: 'Parcours académique'),
          Card(
            child: Column(
              children: [
                InfoTile(
                  icon: Icons.menu_book_outlined,
                  label: 'Filière',
                  value: portfolio.speciality,
                ),
                InfoTile(
                  icon: Icons.stairs_outlined,
                  label: 'Niveau',
                  value: portfolio.level,
                ),
                InfoTile(
                  icon: Icons.account_balance_outlined,
                  label: 'Établissement',
                  value: portfolio.school,
                ),
              ],
            ),
          ),
          const SectionTitle(title: 'Contact'),
          Card(
            child: Column(
              children: [
                InfoTile(
                  icon: Icons.email_outlined,
                  label: 'E-mail',
                  value: portfolio.email,
                ),
                InfoTile(
                  icon: Icons.phone_outlined,
                  label: 'Téléphone',
                  value: portfolio.phone,
                ),
                InfoTile(
                  icon: Icons.code,
                  label: 'GitHub',
                  value: portfolio.githubUsername,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
              ),
              onPressed: () => _editProfile(context),
              icon: const Icon(Icons.edit),
              label: const Text('Modifier le profil'),
            ),
          ),
        ],
      ),
    );
  }
}
