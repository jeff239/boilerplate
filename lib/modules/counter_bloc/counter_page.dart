import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_cubit.dart';

/// CounterPage demonstrates the minimal Cubit + UI wiring.
///
/// Concepts shown:
/// - BlocProvider: creates and provides CounterCubit to the subtree
/// - BlocBuilder: rebuilds only when the cubit's state changes
/// - context.read<T>() vs context.watch<T>() differences (we use read in handlers)
class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterCubit(),
      child: const _CounterView(),
    );
  }
}

class _CounterView extends StatelessWidget {
  const _CounterView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Module 1: Cubit Counter'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Current count:',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            // BlocBuilder listens to CounterCubit and rebuilds on each emit
            BlocBuilder<CounterCubit, int>(
              builder: (context, state) {
                return Text(
                  '$state',
                  style: theme.textTheme.displaySmall,
                );
              },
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
                OutlinedButton.icon(
                  onPressed: () => context.read<CounterCubit>().reset(),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                ),
              ],
            ),
            const SizedBox(height: 32),
            const _QuickNotes(),
          ],
        ),
      ),
    );
  }
}

class _QuickNotes extends StatelessWidget {
  const _QuickNotes();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text('Notes rapides:'),
          SizedBox(height: 8),
          Text('• Cubit émet un nouvel état via emit().'),
          Text('• BlocProvider fournit le Cubit au sous-arbre.'),
          Text('• BlocBuilder reconstruit lorsque l’état change.'),
          Text('• Utilisez context.read pour appeler des méthodes sans rebuild.'),
        ],
      ),
    );
  }
}
