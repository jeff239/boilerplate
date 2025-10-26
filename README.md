# GetX Boilerplate (Modules)

Ce projet Flutter est un boilerplate pédagogique pour apprendre les bases de GetX en organisant chaque sujet en « modules » (dossiers). Chaque module contient :
- bindings/ — injection de dépendances (Bindings)
- controllers/ — logique de présentation (GetxController)
- views/ — UI qui consomme les contrôleurs

Le routage est géré via GetX (GetMaterialApp, GetPage) et la navigation se fait par routes nommées.

## Structure
```
lib/
  app/
    routes/
      app_pages.dart       # Déclare toutes les routes GetPage
      app_routes.dart      # Alias des routes (Routes.home, etc.)
    modules/
      home/
        bindings/home_binding.dart
        controllers/home_controller.dart
        views/home_view.dart
      counter/
        bindings/counter_binding.dart
        controllers/counter_controller.dart
        views/counter_view.dart
  main.dart                # GetMaterialApp + initialRoute
```

## Modules inclus
- Home: Page d’accueil listant les modules
- Counter: Démonstration du state management réactif avec .obs, Obx, Controller et Binding

D’autres modules (Navigation avancée, Services & DI, etc.) peuvent être ajoutés facilement en dupliquant la structure d’un module existant.

## Démarrage
1. Installer les dépendances:
   - Flutter 3.24+ (Dart 3.9+)
   - Exécuter dans le dossier du projet: `flutter pub get`
2. Lancer l’application:
   - `flutter run`
3. Explorez le code dans `lib/app/modules/*` et naviguez dans l’app pour voir chaque module.

## Concepts GetX présentés
- GetMaterialApp: configuration globale de l’app avec GetX
- GetPage: déclarer les routes et leurs Bindings
- Bindings: enregistrer les dépendances (Get.lazyPut, Get.put, etc.)
- GetxController: logique, variables réactives (.obs)
- Obx: mise à jour UI automatique quand une variable réactive change
- Navigation: `Get.toNamed(...)`, `Get.back()`

## Ajouter un nouveau module (exemple)
Supposons que vous créez un module `profile`:
1. Créez les fichiers:
   - `lib/app/modules/profile/bindings/profile_binding.dart`
   - `lib/app/modules/profile/controllers/profile_controller.dart`
   - `lib/app/modules/profile/views/profile_view.dart`
2. Enregistrez la route dans `lib/app/routes/app_pages.dart` en ajoutant un GetPage avec:
   - name: Routes.profile
   - page: () => const ProfileView()
   - binding: ProfileBinding()
3. Ajoutez un bouton vers cette route depuis la HomeView.

## Ressources utiles
- GetX: https://pub.dev/packages/get
- Documentation Flutter: https://docs.flutter.dev/
