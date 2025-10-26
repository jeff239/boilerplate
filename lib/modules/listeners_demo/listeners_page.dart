import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../counter_bloc/counter_cubit.dart';
import '../providers_demo/providers_page.dart' show ThemeCubit; // réutilise ThemeCubit

/// Module 4: Listeners & Consumer
/// ---------------------------------------------
/// - BlocListener: écoute les changements d'état pour déclencher des effets (SnackBar, navigation...)
/// - MultiBlocListener: agréger plusieurs listeners proprement
/// - BlocConsumer: combine builder + listener avec buildWhen/listenWhen
class ListenersPage extends StatelessWidget {
  const ListenersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CounterCubit()),
        BlocProvider(create: (_) => ThemeCubit()),
      ],
      child: const _ListenersView(),
    );
  }
}

class _ListenersView extends StatelessWidget {
  const _ListenersView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Module 4: Listeners & Consumer')),
      body: MultiBlocListener(
        listeners: [
          // 1) Listener simple: avertit quand un seuil est atteint
          BlocListener<CounterCubit, int>(
            listenWhen: (prev, curr) => curr != prev && (curr % 5 == 0),
            listener: (context, count) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Bravo! multiple de 5: $count')),
              );
            },
          ),
          // 2) Listener sur le thème
          BlocListener<ThemeCubit, bool>(
            listener: (context, isDark) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Thème: ' + (isDark ? 'Sombre' : 'Clair'))),
              );
            },
          ),
        ],
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('BlocConsumer ci-dessous combine UI + réactions',
                  style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              BlocConsumer<CounterCubit, int>(
                // buildWhen: contrôle quand rebuild
                buildWhen: (prev, curr) => curr != prev,
                // listenWhen: contrôle quand listener déclenche
                listenWhen: (prev, curr) => curr > prev,
                listener: (context, state) {
                  // effet uniquement à l\'incrémentation
                  debugPrint('Incrémentation -> $state');
                },
                builder: (context, state) {
                  return Row(
                    children: [
                      Text('Count: $state', style: theme.textTheme.headlineSmall),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: () => context.read<CounterCubit>().increment(),
                        child: const Text('Increment'),
                      ),
                      const SizedBox(width: 8),
                      OutlinedButton(
                        onPressed: () => context.read<CounterCubit>().decrement(),
                        child: const Text('Decrement'),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () => context.read<ThemeCubit>().toggle(),
                icon: const Icon(Icons.brightness_6),
                label: const Text('Toggle theme (déclenche un listener)'),
              ),
              const SizedBox(height: 20),
              const _Notes(),
            ],
          ),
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
      'BlocListener: effets secondaires (SnackBar, navigation, analytics).\n'
      'MultiBlocListener: pour éviter d\'imbriquer plusieurs BlocListener.\n'
      'BlocConsumer: combine builder + listener + filtres buildWhen/listenWhen.',
    );
  }
}
