# Flutter BLoC Boilerplate (Modules/Lessons)

Ce projet est un boilerplate pédagogique pour apprendre BLoC, flutter_bloc et hydrated_bloc par modules (leçons). Chaque module est un dossier indépendant avec une mini‑démo et de nombreux commentaires en français.

## Comment démarrer

1. Prérequis: Flutter SDK installé (Dart 3.9+)
2. Dans le dossier du projet, exécutez: `flutter pub get`
3. Lancez: `flutter run`
4. L’app s’ouvre sur un menu listant tous les modules.

## Modules disponibles (parcours conseillé)

1) Module 1 — Cubit Counter (bases)
- Dossier: `lib/modules/counter_bloc`
- Concepts: Cubit, BlocProvider, BlocBuilder, context.read

2) Module 2 — BlocSelector
- Dossier: `lib/modules/selector_demo`
- Concepts: BlocBuilder vs BlocSelector, sélectionner une "slice" d’état pour réduire les rebuilds

3) Module 3 — Providers (MultiBlocProvider) + context.read/watch/select
- Dossier: `lib/modules/providers_demo`
- Concepts: fournir plusieurs Cubits/Blocs, différences read vs watch vs select

4) Module 4 — Listeners & Consumer
- Dossier: `lib/modules/listeners_demo`
- Concepts: BlocListener, MultiBlocListener, BlocConsumer, filtres listenWhen/buildWhen

5) Module 5 — RepositoryProvider & MultiRepositoryProvider
- Dossier: `lib/modules/repository_demo`
- Concepts: injection de dépendances (repositories/services) + consommation dans un Cubit/Bloc

6) Module 6 — Hydrated (persistant)
- Dossier: `lib/modules/hydrated_demo`
- Concepts: HydratedStorage, HydratedCubit (toJson/fromJson), clear du stockage

## Structure (simplifiée)

```
lib/
  main.dart                -> initialise HydratedStorage + route vers le menu
  modules/
    home/
      modules_home_page.dart
    counter_bloc/
      counter_cubit.dart
      counter_page.dart
    selector_demo/
      selector_page.dart
    providers_demo/
      providers_page.dart
    listeners_demo/
      listeners_page.dart
    repository_demo/
      quote_repository.dart
      quote_cubit.dart
      repository_page.dart
    hydrated_demo/
      hydrated_counter_cubit.dart
      hydrated_counter_page.dart
```

## Notes importantes

- flutter_bloc expose des widgets prêts à l’emploi:
  - BlocProvider, MultiBlocProvider (fournir des blocs/cubits)
  - BlocBuilder, BlocSelector (reconstruire l’UI)
  - BlocListener, MultiBlocListener (effets secondaires)
  - BlocConsumer (builder + listener en un seul widget)
  - RepositoryProvider, MultiRepositoryProvider (injection de services)
- hydrated_bloc ajoute la persistance locale:
  - Initialisation faite dans `main.dart` via HydratedStorage
  - Implémentez toJson/fromJson dans vos HydratedCubit/Bloc

## Conseils d'apprentissage

- Lisez attentivement les commentaires dans les fichiers de chaque module.
- Modifiez les démos (ex: ajoutez des règles métier, des validations, des effets) pour pratiquer.
- Inspirez-vous de la structure pour vos propres apps (combiner MultiRepositoryProvider + MultiBlocProvider, etc.).

## Ressources

- flutter_bloc: https://pub.dev/packages/flutter_bloc
- hydrated_bloc: https://pub.dev/packages/hydrated_bloc
- Documentation officielle Flutter: https://docs.flutter.dev/
