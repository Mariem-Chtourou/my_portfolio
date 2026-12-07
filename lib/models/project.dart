class Project {
  String title;
  String description;
  String technologies;
  String year;
  String link; // lien GitHub ou démo (optionnel)

  Project({
    required this.title,
    required this.description,
    required this.technologies,
    required this.year,
    this.link = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'technologies': technologies,
      'year': year,
      'link': link,
    };
  }

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      technologies: json['technologies'] ?? '',
      year: json['year'] ?? '',
      link: json['link'] ?? '',
    );
  }
}
