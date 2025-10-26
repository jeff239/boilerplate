import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Module 05: StreamProvider
// Objectif: Écouter un flux de données (timer) et réagir en temps réel.
// Concepts: StreamProvider, AsyncValue, cancel, autoDispose

Stream<int> tickerStream() async* {
  int i = 0;
  while (true) {
    await Future<void>.delayed(const Duration(seconds: 1));
    yield i++;
  }
}

final tickerProvider = StreamProvider.autoDispose<int>((ref) async* {
  yield* tickerStream();
});

class TickerScreen extends ConsumerWidget {
  const TickerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(tickerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('StreamProvider · Ticker')),
      body: Center(
        child: async.when(
          data: (value) => Text('Tick: $value', style: Theme.of(context).textTheme.headlineLarge),
          loading: () => const CircularProgressIndicator(),
          error: (e, _) => Text('Erreur: $e'),
        ),
      ),
    );
  }
}
