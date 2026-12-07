# MyPortfolio – Mon portfolio étudiant (Projet DS)

Application Flutter qui présente et gère **mon portfolio étudiant** (projet réalisé seul).
Le code suit la méthode des ateliers HomeControl : `MaterialApp` + thème indigo,
dossiers `pages/` et `widgets/`, `StatelessWidget` / `StatefulWidget`, `setState()`,
`Form` + `GlobalKey<FormState>` + `validator`, `TextEditingController` + `dispose()`,
`DropdownButtonFormField`, `RadioGroup`, `Drawer`, `Card`, `Stack` / `Positioned`, `Wrap`,
`SnackBar` et les callbacks (comme `onDeviceAdded` de l'atelier 4).

## Lancer le projet

```
cd my_portfolio
flutter pub get
flutter run
```

Tests automatiques : `flutter test` (7 tests).

- Flutter 3.35 ou plus récent est nécessaire (à cause de `RadioGroup`). Testé avec Flutter 3.50.2.
- Si Android Studio signale un problème dans les dossiers `android/` ou `ios/` avec votre
  version de Flutter, lancer `flutter create .` dans le dossier du projet : cela régénère
  ces dossiers sans toucher à `lib/`.
- L'onglet GitHub a besoin d'Internet. Sur un vrai téléphone Android, la permission Internet
  est déclarée dans `android/app/src/main/AndroidManifest.xml`.

## À personnaliser avant la soutenance

Le portfolio démarre avec des données d'exemple (« Étudiant Un »).
Deux façons de mettre vos vraies informations :
1. Dans l'application : ouvrir le portfolio, onglet **Profil**, bouton **Modifier le profil**
   (et y mettre votre nom d'utilisateur GitHub).
2. Dans le code : `lib/services/storage_service.dart`, méthode `defaultPortfolio()`.
   Si vous changez le code après un premier lancement, utilisez **Réinitialiser les données**
   dans le Drawer pour recharger les valeurs du code.

## Packages utilisés

| Package | Rôle |
|---|---|
| `http` (déjà cité dans le cours, slide pubspec.yaml) | appel de l'API REST |
| `shared_preferences` | conserver les données après la fermeture de l'application |

## Structure

```
lib/
├── main.dart                      MaterialApp, thème, page d'accueil
├── models/
│   ├── portfolio.dart             infos perso/académiques + listes (toJson / fromJson)
│   ├── skill.dart                 compétence (nom, niveau)
│   ├── project.dart               projet (titre, description, technologies, année, lien)
│   └── github_repo.dart           dépôt reçu de l'API GitHub
├── services/
│   ├── storage_service.dart       sauvegarde / lecture JSON avec SharedPreferences
│   └── api_service.dart           GET https://api.github.com/users/{nom}/repos
├── pages/
│   ├── home_page.dart             accueil : le portfolio + Drawer
│   ├── portfolio_page.dart        le portfolio : BottomNavigationBar à 4 onglets
│   ├── profile_form_page.dart     modifier les infos personnelles et académiques
│   ├── skill_form_page.dart       ajouter / modifier une compétence (RadioGroup)
│   ├── project_form_page.dart     ajouter / modifier un projet
│   └── about_page.dart            À propos
└── widgets/
    ├── portfolio_card.dart        carte d'un étudiant sur l'accueil
    ├── profile_section.dart       onglet Profil
    ├── skills_section.dart        onglet Compétences
    ├── projects_section.dart      onglet Projets
    ├── github_section.dart        onglet GitHub (API REST)
    ├── stat_card.dart             même widget que dans HomeControl
    ├── info_tile.dart, section_title.dart
    └── confirm_dialog.dart        confirmation de suppression + SnackBar de succès
```

## Couverture du cahier des charges

| Exigence | Comment c'est réalisé |
|---|---|
| Un portfolio étudiant | `HomePage` affiche le `Portfolio` (stocké dans une `List<Portfolio>`, ce qui permettrait d'en ajouter d'autres) avec ses infos, compétences et projets |
| Consultation du portfolio | `PortfolioCard` sur l'accueil + accès direct dans le Drawer → `PortfolioPage` |
| Informations personnelles et académiques | onglet **Profil** : nom, présentation, filière, niveau, établissement, e-mail, téléphone, GitHub |
| Mise en valeur des compétences et des projets | onglet **Compétences** (niveau avec barre de progression) et onglet **Projets** (cartes, technologies en `Chip` dans un `Wrap`, lien) ; compteurs avec `StatCard` |
| Ajout, modification, suppression | compétences et projets : bouton Ajouter, icône Modifier, icône Supprimer avec `AlertDialog` de confirmation ; profil : page Modifier le profil. Formulaires validés avec `validator` |
| Conservation des données après fermeture | `StorageService` : `toJson()` → `jsonEncode` → `SharedPreferences` à chaque changement ; relu dans `initState()` de `HomePage` |
| Données d'un service externe via une API REST | onglet **GitHub** : `ApiService.fetchRepos()` avec `http.get`, `jsonDecode`, `GithubRepo.fromJson` ; chargement (`CircularProgressIndicator`), gestion d'erreur + bouton Réessayer |
| Navigation fluide entre les sections | `Drawer`, `Navigator.push` / `Navigator.pop` (les formulaires renvoient leur résultat avec `pop`), `BottomNavigationBar` pour les 4 sections d'un portfolio |

### Fonctionnalités supplémentaires
- Importer un dépôt GitHub comme projet du portfolio (bouton ⊕ dans l'onglet GitHub).
- Réinitialiser les données depuis le Drawer.
- Messages de confirmation (`SnackBar` vert, comme dans l'atelier 4).

## Expliquer le fonctionnement (pour la soutenance)

1. **Démarrage** : `HomePage.initState()` appelle `StorageService.loadPortfolio()`. Au premier
   lancement il n'y a rien d'enregistré, donc on prend `defaultPortfolio()`.
2. **Ouvrir un portfolio** : `Navigator.push` vers `PortfolioPage`, en lui passant le portfolio et
   un callback `onChanged`.
3. **Modifier** : un onglet ouvre un formulaire avec `Navigator.push`. Le formulaire valide les
   champs, puis renvoie l'objet avec `Navigator.pop(context, objet)`. L'onglet met à jour la liste
   et appelle `onChanged()`.
4. **Enregistrer** : `onChanged` remonte jusqu'à `HomePage._saveData()`, qui fait `setState()` puis
   `StorageService.savePortfolio()` (même principe que le callback `onDeviceAdded` de l'atelier 4).
5. **API** : l'onglet GitHub est un `StatefulWidget` ; `initState()` lance `ApiService.fetchRepos()`,
   puis `setState()` affiche la liste, ou un message d'erreur.
