import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Module 06: Notifier / AsyncNotifier (API Riverpod 2.x)
// Objectif: Utiliser la nouvelle API Notifier pour gérer un état typé.
// Concepts: NotifierProvider, ref, build(), méthodes d'actions

class LikeNotifier extends Notifier<int> {
  @override
  int build() {
    // État initial
    return 0;
  }

  void toggleLike() {
    state = state + 1;
  }

  void reset() {
    state = 0;
  }
}

final likeProvider = NotifierProvider<LikeNotifier, int>(LikeNotifier.new);

class LikeNotifierScreen extends ConsumerWidget {
  const LikeNotifierScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final likes = ref.watch(likeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Notifier · Likes')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.favorite, size: 64, color: Colors.pink.shade400),
            const SizedBox(height: 8),
            Text('$likes', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 8),
            Text(
              'Chaque appui incrémente le compteur.\n'
              'Notifier offre une syntaxe moderne et simple.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'like',
            onPressed: () => ref.read(likeProvider.notifier).toggleLike(),
            child: const Icon(Icons.favorite),
          ),
          const SizedBox(height: 12),
          FloatingActionButton(
            heroTag: 'reset',
            onPressed: () => ref.read(likeProvider.notifier).reset(),
            child: const Icon(Icons.restart_alt),
          ),
        ],
      ),
    );
  }
}
