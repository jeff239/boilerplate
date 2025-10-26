import 'package:get/get.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/counter/bindings/counter_binding.dart';
import '../modules/counter/views/counter_view.dart';
import '../modules/navigation/bindings/navigation_binding.dart';
import '../modules/navigation/views/navigation_view.dart';
import '../modules/navigation/views/navigation_detail_view.dart';
import '../modules/ui_feedback/bindings/ui_feedback_binding.dart';
import '../modules/ui_feedback/views/ui_feedback_view.dart';
import '../modules/storage/bindings/storage_binding.dart';
import '../modules/storage/views/storage_view.dart';
import '../modules/i18n/bindings/i18n_binding.dart';
import '../modules/i18n/views/i18n_view.dart';
import '../modules/themes/bindings/themes_binding.dart';
import '../modules/themes/views/themes_view.dart';
import '../modules/validators/bindings/validators_binding.dart';
import '../modules/validators/views/validators_view.dart';
import '../modules/di/bindings/di_binding.dart';
import '../modules/di/views/di_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static final routes = <GetPage<dynamic>>[
    GetPage(
      name: Routes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.counter,
      page: () => const CounterView(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: Routes.navigation,
      page: () => const NavigationView(),
      binding: NavigationBinding(),
    ),
    GetPage(
      name: Routes.navigationDetail,
      page: () => const NavigationDetailView(),
    ),
    GetPage(
      name: Routes.uiFeedback,
      page: () => const UiFeedbackView(),
      binding: UiFeedbackBinding(),
    ),
    GetPage(
      name: Routes.storage,
      page: () => const StorageView(),
      binding: StorageBinding(),
    ),
    GetPage(
      name: Routes.i18n,
      page: () => const I18nView(),
      binding: I18nBinding(),
    ),
    GetPage(
      name: Routes.themes,
      page: () => const ThemesView(),
      binding: ThemesBinding(),
    ),
    GetPage(
      name: Routes.validators,
      page: () => const ValidatorsView(),
      binding: ValidatorsBinding(),
    ),
    GetPage(
      name: Routes.di,
      page: () => const DiView(),
      binding: DiBinding(),
    ),
  ];
}
