import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:my_portfolio/main.dart';
import 'package:my_portfolio/models/portfolio.dart';
import 'package:my_portfolio/services/api_service.dart';
import 'package:my_portfolio/services/storage_service.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('Portfolio toJson / fromJson garde toutes les données', () {
    final p = StorageService.defaultPortfolio();
    final copy = Portfolio.fromJson(jsonDecode(jsonEncode(p.toJson())));
    expect(copy.fullName, p.fullName);
    expect(copy.skills.length, p.skills.length);
    expect(copy.projects.first.title, p.projects.first.title);
  });

  test('Les données sont conservées (SharedPreferences)', () async {
    final portfolio = await StorageService.loadPortfolio();
    portfolio.fullName = 'Nom modifié';
    await StorageService.savePortfolio(portfolio);

    final reloaded = await StorageService.loadPortfolio();
    expect(reloaded.fullName, 'Nom modifié');
  });

  test('API GitHub : lecture des dépôts', () async {
    ApiService.client = MockClient((request) async {
      expect(request.url.path, '/users/demo/repos');
      return http.Response(
        jsonEncode([
          {
            'name': 'mon-app',
            'description': 'Une app',
            'language': 'Dart',
            'stargazers_count': 3,
            'html_url': 'https://github.com/demo/mon-app',
            'updated_at': '2026-05-01T10:00:00Z',
          }
        ]),
        200,
        headers: {'content-type': 'application/json; charset=utf-8'},
      );
    });
    final repos = await ApiService.fetchRepos('demo');
    expect(repos.length, 1);
    expect(repos.first.name, 'mon-app');
    expect(repos.first.stars, 3);
  });

  test('API GitHub : utilisateur introuvable', () async {
    ApiService.client = MockClient((request) async => http.Response('', 404));
    expect(ApiService.fetchRepos('inconnu'), throwsException);
  });

  testWidgets('Accueil : le portfolio est affiché', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.text('Votre Nom'), findsOneWidget);
  });

  testWidgets('Ajouter puis supprimer une compétence', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    // Ouvrir le portfolio puis l'onglet Compétences
    await tester.tap(find.text('Votre Nom'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.star_outline).last);
    await tester.pumpAndSettle();

    // Ajouter
    await tester.tap(find.text('Ajouter une compétence'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Firebase');
    await tester.tap(find.text('Avancé'));
    await tester.tap(find.text('Valider'));
    await tester.pumpAndSettle();
    expect(find.text('Firebase'), findsOneWidget);

    // Vérifier l'enregistrement
    var saved = await StorageService.loadPortfolio();
    expect(saved.skills.any((s) => s.name == 'Firebase'), isTrue);

    // Supprimer
    final card = find.ancestor(
      of: find.text('Firebase'),
      matching: find.byType(ListTile),
    );
    await tester.tap(find.descendant(
      of: card,
      matching: find.byIcon(Icons.delete_outline),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Supprimer'));
    await tester.pumpAndSettle();
    expect(find.text('Firebase'), findsNothing);

    saved = await StorageService.loadPortfolio();
    expect(saved.skills.any((s) => s.name == 'Firebase'), isFalse);
  });

  testWidgets('Projet : validation du formulaire', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Votre Nom'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.work_outline).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ajouter un projet'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Valider'));
    await tester.pumpAndSettle();
    expect(find.text('Titre obligatoire'), findsOneWidget);
    expect(find.text('Année obligatoire'), findsOneWidget);
  });
}
