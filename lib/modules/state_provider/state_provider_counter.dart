import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Module 02: StateProvider
// Objectif: Gérer un petit état primitif (int) avec un counter.
// Concepts: StateProvider, ref.watch, ref.read, state

final counterProvider = StateProvider<int>((ref) => 0);

class StateProviderCounterScreen extends ConsumerWidget {
  const StateProviderCounterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('StateProvider · Counter')),
      body: Center(
        child: Text('Compteur: $count', style: Theme.of(context).textTheme.headlineMedium),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'inc',
            onPressed: () => ref.read(counterProvider.notifier).state++,
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 12),
          FloatingActionButton(
            heroTag: 'dec',
            onPressed: () => ref.read(counterProvider.notifier).state--,
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}
