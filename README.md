2SH

Présentation

2SH est une application multiplateforme développée avec Flutter et Dart.

Le projet est conçu avec une architecture permettant son exécution sur plusieurs environnements, notamment Android, iOS, Web, Windows, Linux et macOS.

L'application intègre une interface d'accueil avec écran de démarrage, animation d'apparition du logo et navigation vers le parcours d'intégration utilisateur.

Fonctionnalités

- Écran de démarrage personnalisé
- Animation d'apparition du logo
- Écran d'onboarding
- Navigation entre les différentes interfaces
- Interface adaptée à l'écosystème Flutter
- Support multiplateforme
- Gestion des ressources graphiques via les assets Flutter

Technologies utilisées

- Flutter
- Dart
- Material Design
- Flutter Lints

Environnement

- Dart SDK "^3.11.0"
- Flutter SDK
- Android Studio ou Visual Studio Code recommandé

Structure du projet

2SH/
├── android/              # Configuration Android
├── assets/
│   └── images/           # Ressources graphiques
├── ios/                  # Configuration iOS
├── lib/                  # Code source Dart
│   ├── main.dart
│   └── onboarding_screen.dart
├── linux/                # Configuration Linux
├── macos/                # Configuration macOS
├── test/                 # Tests
├── web/                  # Configuration Web
├── windows/              # Configuration Windows
├── analysis_options.yaml # Configuration de l'analyse statique
├── pubspec.yaml          # Dépendances et configuration Flutter
└── README.md             # Documentation du projet

Prérequis

Avant de lancer le projet, assurez-vous d'avoir installé :

1. Flutter
2. Dart SDK compatible avec la version définie dans "pubspec.yaml"
3. Un environnement de développement compatible avec Flutter
4. Un émulateur ou un appareil physique pour Android/iOS si nécessaire

Vérifiez votre environnement avec :

flutter doctor

Installation

Clonez le dépôt :

git clone https://github.com/preskooobz/2SH.git

Accédez au projet :

cd 2SH

Installez les dépendances :

flutter pub get

Lancement de l'application

Pour lancer l'application en mode développement :

flutter run

Pour sélectionner une plateforme spécifique :

flutter devices

Puis :

flutter run -d <device>

Analyse du code

Le projet utilise les règles d'analyse recommandées par Flutter.

Pour analyser le code :

flutter analyze

Tests

Les tests peuvent être exécutés avec :

flutter test

Build

Android

Pour générer un APK :

flutter build apk

Pour générer une version destinée à la publication :

flutter build appbundle

Web

flutter build web

Windows

flutter build windows

Linux

flutter build linux

macOS

flutter build macos

iOS

flutter build ios

Gestion des assets

Les ressources graphiques de l'application sont stockées dans :

assets/images/

Elles sont déclarées dans "pubspec.yaml" afin d'être accessibles depuis l'application Flutter.

Architecture actuelle

Le point d'entrée de l'application est "lib/main.dart".

L'application démarre avec "MyApp", configure le thème Material et affiche le "SplashScreen". Après l'affichage du splash screen, l'utilisateur est redirigé vers l'écran d'onboarding.

Cette séparation permet de faire évoluer progressivement l'application vers une architecture plus modulaire à mesure que de nouvelles fonctionnalités seront ajoutées.

Qualité du code

Le projet utilise "flutter_lints" afin d'appliquer des règles permettant d'améliorer la lisibilité, la cohérence et la qualité du code Dart.

Avant chaque contribution, il est recommandé d'exécuter :

flutter analyze
flutter test

Développement

Pour contribuer au développement :

1. Forkez le dépôt.
2. Créez une branche dédiée à votre fonctionnalité.

git checkout -b feature/ma-fonctionnalite

3. Effectuez vos modifications.
4. Vérifiez le code.

flutter analyze
flutter test

5. Commitez vos changements.

git add .
git commit -m "feat: ajout de ma fonctionnalité"

6. Poussez votre branche.

git push origin feature/ma-fonctionnalite

7. Ouvrez une Pull Request.

Version

Version actuelle :

1.0.0+1

La version est définie dans "pubspec.yaml".

Auteur

Preskooobz

GitHub : https://github.com/preskooobz

Licence

Ce projet n'est actuellement pas destiné à être publié sur "pub.dev".

Toute utilisation, modification ou redistribution du projet doit respecter les conditions définies par son auteur.
