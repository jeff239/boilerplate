import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Module 03: StateNotifierProvider
// Objectif: Séparer la logique métier (StateNotifier) de l'UI.
// Concepts: StateNotifier, StateNotifierProvider, immutabilité, actions

class Todo {
  final String id;
  final String title;
  final bool completed;
  const Todo({required this.id, required this.title, this.completed = false});

  Todo toggle() => Todo(id: id, title: title, completed: !completed);
}

class TodosNotifier extends StateNotifier<List<Todo>> {
  TodosNotifier() : super(const []);

  void add(String title) {
    state = [
      ...state,
      Todo(id: DateTime.now().microsecondsSinceEpoch.toString(), title: title),
    ];
  }

  void toggle(String id) {
    state = [
      for (final t in state) if (t.id == id) t.toggle() else t,
    ];
  }

  void remove(String id) {
    state = state.where((t) => t.id != id).toList();
  }
}

final todosProvider = StateNotifierProvider<TodosNotifier, List<Todo>>(
  (ref) => TodosNotifier(),
);

class TodosScreen extends ConsumerStatefulWidget {
  const TodosScreen({super.key});

  @override
  ConsumerState<TodosScreen> createState() => _TodosScreenState();
}

class _TodosScreenState extends ConsumerState<TodosScreen> {
  final controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final todos = ref.watch(todosProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('StateNotifier · Todos')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      labelText: 'Ajouter une tâche',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _add(),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(onPressed: _add, child: const Text('Ajouter')),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                final t = todos[index];
                return CheckboxListTile(
                  title: Text(t.title),
                  value: t.completed,
                  onChanged: (_) => ref.read(todosProvider.notifier).toggle(t.id),
                  secondary: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => ref.read(todosProvider.notifier).remove(t.id),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _add() {
    final text = controller.text.trim();
    if (text.isEmpty) return;
    ref.read(todosProvider.notifier).add(text);
    controller.clear();
  }
}
