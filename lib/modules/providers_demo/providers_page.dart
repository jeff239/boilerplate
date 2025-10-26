import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc/bloc.dart';

import '../counter_bloc/counter_cubit.dart';

/// Module 3: Providers (BlocProvider, MultiBlocProvider) + read/watch/select
/// -------------------------------------------------------------------------
/// Objectif: apprendre à fournir plusieurs Cubits/Blocs au sous-arbre et à
/// comprendre les différences entre:
/// - context.read<T>()   -> lit l'instance sans s'abonner (pas de rebuild)
/// - context.watch<T>()  -> lit ET s'abonne (rebuild si l'état change)
/// - context.select<T,S>((T) => S) -> s'abonne seulement à une "slice" S
class ProvidersPage extends StatelessWidget {
  const ProvidersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CounterCubit()),
        BlocProvider(create: (_) => ThemeCubit()),
      ],
      child: const _ProvidersView(),
    );
  }
}

class _ProvidersView extends StatelessWidget {
  const _ProvidersView();

  @override
  Widget build(BuildContext context) {
    // watch -> si ThemeCubit émet un nouvel état, ce widget reconstruit
    final isDark = context.watch<ThemeCubit>().state;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Module 3: Providers & context.*')),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        color: isDark ? Colors.black : Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Theme: ' + (isDark ? 'Sombre' : 'Clair'),
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: isDark ? Colors.white : Colors.black,
                  )),
              const SizedBox(height: 12),
              // select -> s'abonne uniquement à la parité issue de CounterCubit
              Builder(
                builder: (context) {
                  final isEven = context.select<CounterCubit, bool>((c) => c.state.isEven);
                  return Text('Parité (select): ' + (isEven ? 'Pair' : 'Impair'),
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: isDark ? Colors.white70 : Colors.black87,
                      ));
                },
              ),
              const SizedBox(height: 12),
              // BlocBuilder -> s'abonne à l'état entier (int)
              BlocBuilder<CounterCubit, int>(
                builder: (_, count) => Text('Count (builder): $count',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: isDark ? Colors.white : Colors.black,
                    )),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 12,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => context.read<CounterCubit>().increment(), // read -> pas de rebuild
                    icon: const Icon(Icons.add),
                    label: const Text('Increment'),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => context.read<CounterCubit>().decrement(),
                    icon: const Icon(Icons.remove),
                    label: const Text('Decrement'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => context.read<ThemeCubit>().toggle(),
                    icon: const Icon(Icons.brightness_6),
                    label: const Text('Toggle theme'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const _Notes(),
            ],
          ),
        ),
      ),
    );
  }
}

/// Un petit Cubit pour gérer le thème (clair/sombre) pour la démo
class ThemeCubit extends Cubit<bool> {
  ThemeCubit() : super(false); // false = clair, true = sombre
  void toggle() => emit(!state);
}

class _Notes extends StatelessWidget {
  const _Notes();
  @override
  Widget build(BuildContext context) {
    return const Text(
      'read: accès direct, pas d\'abonnement (utilisez pour appeler des méthodes).\n'
      'watch: s\'abonne au changement d\'état -> rebuild du widget.\n'
      'select: s\'abonne uniquement à une projection de l\'état (slice).',
      textAlign: TextAlign.left,
    );
  }
}
