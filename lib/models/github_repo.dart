// Un dépôt reçu de l'API REST GitHub
class GithubRepo {
  final String name;
  final String description;
  final String language;
  final int stars;
  final String url;
  final String updatedAt;

  GithubRepo({
    required this.name,
    required this.description,
    required this.language,
    required this.stars,
    required this.url,
    required this.updatedAt,
  });

  factory GithubRepo.fromJson(Map<String, dynamic> json) {
    return GithubRepo(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      language: json['language'] ?? 'Non précisé',
      stars: json['stargazers_count'] ?? 0,
      url: json['html_url'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}
