import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../counter_bloc/counter_cubit.dart';

/// Module 2: BlocSelector
/// -------------------------------------------------
/// Objectif: montrer la différence entre BlocBuilder et BlocSelector.
/// - BlocBuilder<CounterCubit, int>: reconstruit quand l'état (int) change.
/// - BlocSelector<CounterCubit, bool>: dérive une "slice" (ici: parité) et
///   ne reconstruit que si la slice change (false -> true, true -> false).
class SelectorPage extends StatelessWidget {
  const SelectorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterCubit(),
      child: const _SelectorView(),
    );
  }
}

class _SelectorView extends StatelessWidget {
  const _SelectorView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Module 2: BlocSelector')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Affiche la valeur brute (reconstruit à chaque changement de count)
            BlocBuilder<CounterCubit, int>(
              builder: (_, count) => Text('Count = $count',
                  style: theme.textTheme.headlineMedium),
            ),
            const SizedBox(height: 16),
            // Affiche uniquement la parité (reconstruit seulement si la parité change)
            BlocSelector<CounterCubit, int, bool>(
              // Selon la version de flutter_bloc utilisée ici, le selector attend (BuildContext, State)
              selector: (BuildContext context, int count) => count.isEven,
              builder: (_, isEven) => Text(
                isEven ? 'Pair' : 'Impair',
                style: theme.textTheme.titleLarge,
              ),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              children: [
                ElevatedButton.icon(
                  onPressed: () => context.read<CounterCubit>().increment(),
                  icon: const Icon(Icons.add),
                  label: const Text('Increment'),
                ),
                ElevatedButton.icon(
                  onPressed: () => context.read<CounterCubit>().decrement(),
                  icon: const Icon(Icons.remove),
                  label: const Text('Decrement'),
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
    return const Align(
      alignment: Alignment.centerLeft,
      child: Text(
        'Astuce: Utilisez BlocSelector pour éviter des rebuilds inutiles en ne sélectionnant\n'
        'que la partie de l’état qui vous intéresse (slice).',
      ),
    );
  }
}
