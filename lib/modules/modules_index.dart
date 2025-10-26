import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'provider/basic_provider.dart';
import 'state_provider/state_provider_counter.dart';
import 'state_notifier/todos.dart';
import 'future_provider/fetch_user.dart';
import 'stream_provider/ticker.dart';
import 'notifier/like_notifier.dart';

class ModulesHomePage extends StatelessWidget {
  const ModulesHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final modules = <_Module>[
      _Module(
        title: '01 · Provider',
        subtitle: 'Lire une valeur en lecture seule depuis un Provider',
        builder: (_) => const BasicProviderScreen(),
      ),
      _Module(
        title: '02 · StateProvider',
        subtitle: 'Gérer un petit état local (counter)',
        builder: (_) => const StateProviderCounterScreen(),
      ),
      _Module(
        title: '03 · StateNotifierProvider',
        subtitle: 'Modèle de données & logique (Todos)',
        builder: (_) => const TodosScreen(),
      ),
      _Module(
        title: '04 · FutureProvider',
        subtitle: 'Charger des données asynchrones',
        builder: (_) => const FetchUserScreen(),
      ),
      _Module(
        title: '05 · StreamProvider',
        subtitle: 'Écouter un flux en temps réel',
        builder: (_) => const TickerScreen(),
      ),
      _Module(
        title: '06 · Notifier/AsyncNotifier',
        subtitle: 'Nouvelle API Riverpod 2.x',
        builder: (_) => const LikeNotifierScreen(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riverpod · Modules'),
      ),
      body: ListView.separated(
        itemCount: modules.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final m = modules[index];
          return ListTile(
            title: Text(m.title),
            subtitle: Text(m.subtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: m.builder),
              );
            },
          );
        },
      ),
    );
  }
}

class _Module {
  final String title;
  final String subtitle;
  final WidgetBuilder builder;

  _Module({required this.title, required this.subtitle, required this.builder});
}
