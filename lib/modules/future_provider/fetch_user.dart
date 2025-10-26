import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Module 04: FutureProvider
// Objectif: Charger une ressource asynchrone et gérer les états (loading/error/data).
// Concepts: FutureProvider, AsyncValue, when, refresh

class User {
  final int id;
  final String name;
  const User(this.id, this.name);
}

Future<User> _fakeFetchUser() async {
  await Future<void>.delayed(const Duration(seconds: 1));
  if (Random().nextBool()) {
    // 50% de chance d'erreur pour montrer la gestion d'erreurs
    throw Exception('Erreur réseau');
  }
  final id = Random().nextInt(1000);
  return User(id, 'Utilisateur $id');
}

final userFutureProvider = FutureProvider<User>((ref) async {
  return _fakeFetchUser();
});

class FetchUserScreen extends ConsumerWidget {
  const FetchUserScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userFutureProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('FutureProvider · Fetch user'),
        actions: [
          IconButton(
            tooltip: 'Recharger',
            onPressed: () => ref.refresh(userFutureProvider),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Center(
        child: userAsync.when(
          data: (user) => Text('Bonjour, ${user.name} (id=${user.id})'),
          loading: () => const CircularProgressIndicator(),
          error: (e, _) => Text('Oups: $e'),
        ),
      ),
    );
  }
}
