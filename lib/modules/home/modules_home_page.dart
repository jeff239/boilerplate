import 'package:flutter/material.dart';

import '../counter_bloc/counter_page.dart';
import '../selector_demo/selector_page.dart';
import '../providers_demo/providers_page.dart';
import '../listeners_demo/listeners_page.dart';
import '../repository_demo/repository_page.dart';
import '../hydrated_demo/hydrated_counter_page.dart';

/// Page d'accueil listant les modules/"leçons" disponibles.
/// Chaque item explique brièvement le concept et ouvre une démo minimaliste.
class ModulesHomePage extends StatelessWidget {
  const ModulesHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BLoC – Modules de base')),
      body: ListView(
        children: [
          _Tile(
            title: 'Module 1: Cubit Counter',
            subtitle: 'Cubit + BlocProvider + BlocBuilder (bases)'.trim(),
            builder: (_) => const CounterPage(),
          ),
          _Tile(
            title: 'Module 2: BlocSelector',
            subtitle:
                'Différence BlocBuilder vs BlocSelector, réduire les rebuilds',
            builder: (_) => const SelectorPage(),
          ),
          _Tile(
            title: 'Module 3: Providers (MultiBlocProvider)',
            subtitle:
                'BlocProvider, MultiBlocProvider, read/watch/select dans le context',
            builder: (_) => const ProvidersPage(),
          ),
          _Tile(
            title: 'Module 4: Listeners & Consumer',
            subtitle:
                'BlocListener, MultiBlocListener, BlocConsumer, listenWhen/buildWhen',
            builder: (_) => const ListenersPage(),
          ),
          _Tile(
            title: 'Module 5: RepositoryProvider',
            subtitle:
                'RepositoryProvider/MultiRepositoryProvider + injection dans un Bloc/Cubit',
            builder: (_) => const RepositoryPage(),
          ),
          _Tile(
            title: 'Module 6: Hydrated (persistant)',
            subtitle:
                'HydratedStorage, HydratedCubit/Bloc pour persister l’état entre redémarrages',
            builder: (_) => const HydratedCounterPage(),
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  final String title;
  final String subtitle;
  final WidgetBuilder builder;
  const _Tile({required this.title, required this.subtitle, required this.builder});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: builder),
      ),
    );
  }
}
