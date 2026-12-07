class Skill {
  String name;
  String level; // Débutant, Intermédiaire ou Avancé

  Skill({required this.name, required this.level});

  Map<String, dynamic> toJson() {
    return {'name': name, 'level': level};
  }

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(name: json['name'] ?? '', level: json['level'] ?? 'Débutant');
  }
}
