import 'package:flutter/material.dart';

import '../models/portfolio.dart';
import '../widgets/github_section.dart';
import '../widgets/profile_section.dart';
import '../widgets/projects_section.dart';
import '../widgets/skills_section.dart';

// Page d'un étudiant : 4 sections accessibles avec la BottomNavigationBar
class PortfolioPage extends StatefulWidget {
  final Portfolio portfolio;
  final VoidCallback onChanged;

  const PortfolioPage({
    super.key,
    required this.portfolio,
    required this.onChanged,
  });

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  int _currentIndex = 0;

  // Appelé par les sections après chaque modification
  void _onSectionChanged() {
    setState(() {});
    widget.onChanged(); // HomePage enregistre les données
  }

  @override
  Widget build(BuildContext context) {
    final sections = [
      ProfileSection(portfolio: widget.portfolio, onChanged: _onSectionChanged),
      SkillsSection(portfolio: widget.portfolio, onChanged: _onSectionChanged),
      ProjectsSection(
        portfolio: widget.portfolio,
        onChanged: _onSectionChanged,
      ),
      GithubSection(portfolio: widget.portfolio, onChanged: _onSectionChanged),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(widget.portfolio.fullName)),
      body: SafeArea(child: sections[_currentIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.indigo,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star_outline),
            label: 'Compétences',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.work_outline),
            label: 'Projets',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.cloud_outlined),
            label: 'GitHub',
          ),
        ],
      ),
    );
  }
}
