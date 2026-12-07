import 'project.dart';
import 'skill.dart';

class Portfolio {
  String fullName;
  String speciality; // filière
  String level; // niveau d'études
  String school; // établissement
  String email;
  String phone;
  String bio;
  String githubUsername;
  List<Skill> skills;
  List<Project> projects;

  Portfolio({
    required this.fullName,
    required this.speciality,
    required this.level,
    required this.school,
    required this.email,
    required this.phone,
    required this.bio,
    required this.githubUsername,
    required this.skills,
    required this.projects,
  });

  // Initiales affichées dans le CircleAvatar (ex : "Mariem Ben Ali" -> "MB")
  String get initials {
    final parts = fullName.trim().split(' ').where((p) => p.isNotEmpty);
    return parts.take(2).map((p) => p[0].toUpperCase()).join();
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'speciality': speciality,
      'level': level,
      'school': school,
      'email': email,
      'phone': phone,
      'bio': bio,
      'githubUsername': githubUsername,
      'skills': skills.map((s) => s.toJson()).toList(),
      'projects': projects.map((p) => p.toJson()).toList(),
    };
  }

  factory Portfolio.fromJson(Map<String, dynamic> json) {
    return Portfolio(
      fullName: json['fullName'] ?? '',
      speciality: json['speciality'] ?? '',
      level: json['level'] ?? '',
      school: json['school'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      bio: json['bio'] ?? '',
      githubUsername: json['githubUsername'] ?? '',
      skills: (json['skills'] as List? ?? [])
          .map((s) => Skill.fromJson(s))
          .toList(),
      projects: (json['projects'] as List? ?? [])
          .map((p) => Project.fromJson(p))
          .toList(),
    );
  }
}
