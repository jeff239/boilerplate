import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

import 'hydrated_counter_cubit.dart';

/// Module 6: Hydrated (persistant)
/// --------------------------------
/// Cette page montre comment persister un état avec HydratedCubit.
/// Points clés:
/// - Initialisation de HydratedStorage dans main.dart (voir main()).
/// - Implémenter toJson/fromJson pour sérialiser l'état.
/// - Utiliser HydratedBloc.storage.clear() pour vider le stockage.
class HydratedCounterPage extends StatelessWidget {
  const HydratedCounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HydratedCounterCubit(),
      child: const _HydratedCounterView(),
    );
  }
}

class _HydratedCounterView extends StatelessWidget {
  const _HydratedCounterView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Module 6: HydratedCounterCubit'),
        actions: [
          IconButton(
            tooltip: 'Vider le stockage Hydrated',
            onPressed: () async {
              await HydratedBloc.storage.clear();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('HydratedStorage vidé.')),
                );
              }
            },
            icon: const Icon(Icons.delete_forever),
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('La valeur est persistée entre redémarrages:',
                style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            BlocBuilder<HydratedCounterCubit, int>(
              builder: (_, state) => Text('$state',
                  style: theme.textTheme.displaySmall),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              children: [
                ElevatedButton.icon(
                  onPressed: () => context.read<HydratedCounterCubit>().increment(),
                  icon: const Icon(Icons.add),
                  label: const Text('Increment'),
                ),
                ElevatedButton.icon(
                  onPressed: () => context.read<HydratedCounterCubit>().decrement(),
                  icon: const Icon(Icons.remove),
                  label: const Text('Decrement'),
                ),
                OutlinedButton.icon(
                  onPressed: () => context.read<HydratedCounterCubit>().reset(),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                ),
              ],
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
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.0),
      child: Text(
        'HydratedBloc/HydratedCubit utilise un stockage clé-valeur sous le capot.\n'
        'Assurez-vous d\'initialiser HydratedStorage dans main() avant runApp().\n'
        'La sérialisation se fait via toJson/fromJson. Pour supprimer les données, utilisez HydratedBloc.storage.clear().',
        textAlign: TextAlign.center,
      ),
    );
  }
}
