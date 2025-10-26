import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Module 01: Provider
// Objectif: Lire une valeur en lecture seule.
// Concepts: Provider, ref.read, ConsumerWidget

final appTitleProvider = Provider<String>((ref) => 'Provider · Valeur en lecture seule');
final messageProvider = Provider<String>((ref) => 'Bonjour depuis un Provider!');

class BasicProviderScreen extends ConsumerWidget {
  const BasicProviderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final title = ref.watch(appTitleProvider);
    final message = ref.watch(messageProvider);

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            Text(
              'Astuce: Provider expose une valeur immuable.\n'
              'Utilise-le pour la configuration, les services, etc.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
