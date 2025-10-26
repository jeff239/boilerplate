import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'quote_cubit.dart';
import 'quote_repository.dart';

/// Module 5: RepositoryProvider & MultiRepositoryProvider
/// ------------------------------------------------------
/// Objectif: injecter des dépendances (repositories/services) dans l'arbre,
/// puis les utiliser dans des Blocs/Cubits.
class RepositoryPage extends StatelessWidget {
  const RepositoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => QuoteRepository()),
        // Vous pouvez ajouter d'autres repositories ici
      ],
      child: Builder(
        builder: (context) {
          // Récupérer le repo fourni ci-dessus
          final repo = context.read<QuoteRepository>();
          return BlocProvider(
            create: (_) => QuoteCubit(repo),
            child: const _RepositoryView(),
          );
        },
      ),
    );
  }
}

class _RepositoryView extends StatelessWidget {
  const _RepositoryView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Module 5: RepositoryProvider')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Injection de dépendance avec RepositoryProvider',
                style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            BlocBuilder<QuoteCubit, QuoteState>(
              builder: (context, state) {
                return switch (state) {
                  QuoteInitial() => const Text('Appuyez sur le bouton pour charger'),
                  QuoteLoading() => const CircularProgressIndicator(),
                  QuoteLoaded(:final quote) => Text('“$quote”'),
                  QuoteError(:final error) => Text('Erreur: $error'),
                };
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => context.read<QuoteCubit>().load(),
              icon: const Icon(Icons.refresh),
              label: const Text('Charger une citation'),
            ),
            const SizedBox(height: 24),
            const _Notes(),
          ],
        ),
      ),
    );
  }
}

class _Notes extends StatelessWidget {
  const _Notes();
  @override
  Widget build(BuildContext context) {
    return const Text(
      'RepositoryProvider: met une instance de service (HTTP, DB, etc.) à disposition du sous-arbre.\n'
      'MultiRepositoryProvider: pratique pour fournir plusieurs services d\'un coup.\n'
      'Les Blocs/Cubits peuvent récupérer ces dépendances via context.read<T>() dans create:().',
    );
  }
}
