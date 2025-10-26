import 'dart:ui';

import 'package:get/get.dart';

class AppTranslations extends Translations {
  static const LocaleEN = Locale('en', 'US');
  static const LocaleFR = Locale('fr', 'FR');

  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': {
          'app_title': 'GetX Boilerplate',
          'welcome': 'Welcome, @name!',
          'choose_module': 'Choose a module to learn:',
          'navigation': 'Navigation',
          'state_management': 'State Management (Counter)',
          'ui_feedback': 'Snackbars, Dialogs & BottomSheets',
          'storage': 'Local Storage',
          'i18n': 'Internationalization',
          'themes': 'Themes',
          'validators': 'Validators',
          'di': 'Dependencies (DI)',
          'increment': 'Increment',
          'go_to_detail': 'Go to detail',
          'show_snackbar': 'Show Snackbar',
          'show_dialog': 'Show Dialog',
          'show_bottomsheet': 'Show BottomSheet',
          'save': 'Save',
          'read': 'Read',
          'enter_value': 'Enter a value',
          'switch_to_en': 'Switch to English',
          'switch_to_fr': 'Passer en français',
          'toggle_theme': 'Toggle theme',
          'email': 'Email',
          'validate': 'Validate',
          'invalid_email': 'Invalid email',
          'service_used': 'Service used: @service',
        },
        'fr_FR': {
          'app_title': 'GetX Boilerplate',
          'welcome': 'Bienvenue, @name!',
          'choose_module': 'Choisissez un module pour apprendre :',
          'navigation': 'Navigation',
          'state_management': 'State Management (Counter)',
          'ui_feedback': 'Snackbars, Dialogs & BottomSheets',
          'storage': 'Stockage local',
          'i18n': 'Internationalisation',
          'themes': 'Thèmes',
          'validators': 'Validateurs',
          'di': 'Dépendances (DI)',
          'increment': 'Incrémenter',
          'go_to_detail': 'Aller au détail',
          'show_snackbar': 'Afficher Snackbar',
          'show_dialog': 'Afficher Dialog',
          'show_bottomsheet': 'Afficher BottomSheet',
          'save': 'Enregistrer',
          'read': 'Lire',
          'enter_value': 'Entrez une valeur',
          'switch_to_en': 'Switch to English',
          'switch_to_fr': 'Passer en français',
          'toggle_theme': 'Changer le thème',
          'email': 'Email',
          'validate': 'Valider',
          'invalid_email': 'Email invalide',
          'service_used': 'Service utilisé : @service',
        }
      };
}
