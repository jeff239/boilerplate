# Riverpod · Modules d'apprentissage (boilerplate)

Ce projet Flutter est un petit « boilerplate » pour apprendre Riverpod par modules. Chaque module est une leçon autonome avec un écran dédié, du code commenté et une démonstration minimale.

## Sommaire des modules

1. Provider
   - Lire une valeur immuable (configuration, services, etc.)
   - Fichier: `lib/modules/provider/basic_provider.dart`
2. StateProvider
   - Gérer un petit état primitif (counter)
   - Fichier: `lib/modules/state_provider/state_provider_counter.dart`
3. StateNotifierProvider
   - Séparer l'UI de la logique métier avec un StateNotifier (Todos)
   - Fichier: `lib/modules/state_notifier/todos.dart`
4. FutureProvider
   - Charger des données asynchrones et gérer loading/error/data
   - Fichier: `lib/modules/future_provider/fetch_user.dart`
5. StreamProvider
   - Écouter un flux de données (ticker/chrono)
   - Fichier: `lib/modules/stream_provider/ticker.dart`
6. Notifier / AsyncNotifier (API Riverpod 2.x)
   - Nouvelle API pour gérer l'état avec une classe Notifier
   - Fichier: `lib/modules/notifier/like_notifier.dart`

## Démarrer

1. Prérequis: Flutter SDK installé.
2. Installer les dépendances:
   ```bash
   flutter pub get
   ```
3. Lancer l'application:
   ```bash
   flutter run
   ```
4. Depuis l'écran d'accueil, sélectionnez le module que vous souhaitez explorer.

## Structure principale

- `lib/main.dart`: bootstrap de l'app avec `ProviderScope` et écran d'accueil.
- `lib/modules/modules_index.dart`: liste des modules et navigation.
- `lib/modules/...`: un dossier par module, contenant un écran et les providers associés.

## Conseils

- Lisez les commentaires en haut de chaque fichier de module pour comprendre les objectifs et concepts.
- Modifiez/expérimentez: changez les providers, ajoutez des logs, etc. pour mieux assimiler.

Bon apprentissage !
