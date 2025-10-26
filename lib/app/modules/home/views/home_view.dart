import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('app_title'.tr + ' - Modules'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Obx(() => Text('Bienvenue, ${controller.username.value}!',
                style: Theme.of(context).textTheme.titleMedium)),
            const SizedBox(height: 16),
            Text(
              'Choisissez un module pour apprendre :',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            _ModuleCard(
              title: 'State Management (Counter)',
              description:
                  'Apprenez les bases des contrôleurs, des variables réactives (.obs) et de Obx.',
              onTap: () => Get.toNamed(Routes.counter),
            ),
            const SizedBox(height: 8),
            _ModuleCard(
              title: 'Navigation',
              description: 'Navigation nommée, arguments, offAll, retour, etc.',
              onTap: () => Get.toNamed(Routes.navigation),
            ),
            const SizedBox(height: 8),
            _ModuleCard(
              title: 'Snackbars, Dialogs & BottomSheets',
              description: 'Affichage sans BuildContext via GetX (Get.snackbar, Get.defaultDialog, Get.bottomSheet).',
              onTap: () => Get.toNamed(Routes.uiFeedback),
            ),
            const SizedBox(height: 8),
            _ModuleCard(
              title: 'Stockage local',
              description: 'Persister des valeurs avec GetStorage.',
              onTap: () => Get.toNamed(Routes.storage),
            ),
            const SizedBox(height: 8),
            _ModuleCard(
              title: 'Internationalisation (i18n)',
              description: 'Utiliser Translations, tr, Get.updateLocale.',
              onTap: () => Get.toNamed(Routes.i18n),
            ),
            const SizedBox(height: 8),
            _ModuleCard(
              title: 'Thèmes',
              description: 'Changer le thème en direct et persister avec GetStorage.',
              onTap: () => Get.toNamed(Routes.themes),
            ),
            const SizedBox(height: 8),
            _ModuleCard(
              title: 'Validateurs',
              description: 'Valider des champs avec GetUtils et afficher des erreurs réactives.',
              onTap: () => Get.toNamed(Routes.validators),
            ),
            const SizedBox(height: 8),
            _ModuleCard(
              title: 'Dépendances (DI)',
              description: 'Enregistrer des services (Get.put, Get.lazyPut, Get.find) et les consommer.',
              onTap: () => Get.toNamed(Routes.di),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onTap;

  const _ModuleCard({
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(description),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
