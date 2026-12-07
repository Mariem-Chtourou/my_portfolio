import 'package:flutter/material.dart';

import '../models/portfolio.dart';

class PortfolioCard extends StatelessWidget {
  final Portfolio portfolio;
  final VoidCallback onTap;

  const PortfolioCard({
    super.key,
    required this.portfolio,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                child: Text(
                  portfolio.initials,
                  style: const TextStyle(fontSize: 22),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      portfolio.fullName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(portfolio.speciality),
                    const SizedBox(height: 6),
                    Text(
                      '${portfolio.skills.length} compétences - '
                      '${portfolio.projects.length} projets',
                      style: const TextStyle(color: Colors.indigo),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
