import 'package:flutter/material.dart';

// Une ligne d'information : icône + libellé + valeur
class InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const InfoTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.indigo),
      title: Text(label),
      subtitle: Text(value.isEmpty ? 'Non renseigné' : value),
    );
  }
}
