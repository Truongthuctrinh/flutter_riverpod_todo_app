import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/todos_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todosAsync = ref.watch(filteredTodosProvider);
    final filter = ref.watch(currentFilterProvider);
    final totalCount = ref.watch(todoCountProvider);
    final activeCount = ref.watch(activeTodoCountProvider);
    final completedCount = ref.watch(completedTodoCountProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo App'),
        elevation: 2,
        actions: [
          // Filter Menu
          PopupMenuButton<TodoFilter>(
            icon: const Icon(Icons.filter_list),
            onSelected: (selectedFilter) {
              ref.read(currentFilterProvider.notifier).setFilter(selectedFilter);
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: TodoFilter.all,
                child: Row(
                  children: [
                    if (filter == TodoFilter.all)
                      const Icon(Icons.check, size: 20),
                    const SizedBox(width: 8),
                    const Text('All'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: TodoFilter.active,
                child: Row(
                  children: [
                    if (filter == TodoFilter.active)
                      const Icon(Icons.check, size: 20),
                    const SizedBox(width: 8),
                    const Text('Active'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: TodoFilter.completed,
                child: Row(
                  children: [
                    if (filter == TodoFilter.completed)
                      const Icon(Icons.check, size: 20),
                    const SizedBox(width: 8),
                    const Text('Completed'),
                  ],
                ),
              ),
            ],
          ),
          // More Actions Menu
          PopupMenuButton<String>(
            onSelected: (value) async {
              if (value == 'clear_completed') {
                await ref.read(todosProvider.notifier).clearCompleted();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Completed todos cleared'),
                    ),
                  );
                }
              } else if (value == 'toggle_all') {
                await ref.read(todosProvider.notifier).toggleAll();
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'toggle_all',
                child: Text('Toggle All'),
              ),
              const PopupMenuItem(
                value: 'clear_completed',
                child: Text('Clear Completed'),
              ),
            ],
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Container(
            padding: const EdgeInsets.all(12),
            alignment: Alignment.centerLeft,
            child: totalCount.when(
              data: (total) => activeCount.when(
                data: (active) => completedCount.when(
                  data: (completed) => Text(
                    '$active active • $completed completed • $total total',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: const Color.fromARGB(179, 0, 0, 0),
                        ),
                  ),
                  loading: () => const SizedBox.shrink(),
                  error: (_, __) => const SizedBox.shrink(),
                ),
                loading: () => const SizedBox.shrink(),
                error: (_, __) => const SizedBox.shrink(),
              ),
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
            ),
          ),
        ),
      ),
      body: todosAsync.when(
        data: (todos) {
          if (todos.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.check_circle_outline,
                    size: 100,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _getEmptyMessage(filter),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.grey,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap + to add a new todo',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey,
                        ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: todos.length,
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemBuilder: (context, index) {
              final todo = todos[index];
              return Dismissible(
                key: Key(todo.id),
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(
                    Icons.delete,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
                direction: DismissDirection.endToStart,
                confirmDismiss: (direction) async {
                  return await showDialog<bool>(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Delete Todo'),
                      content: Text('Are you sure you want to delete "${todo.title}"?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context, true),
                          child: const Text(
                            'Delete',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  );
                },
                onDismissed: (_) async {
                  await ref.read(todosProvider.notifier).deleteTodo(todo.id);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('"${todo.title}" deleted'),
                        action: SnackBarAction(
                          label: 'Undo',
                          onPressed: () {
                            // Implement undo functionality if needed
                          },
                        ),
                      ),
                    );
                  }
                },
                child: Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  elevation: 1,
                  child: ListTile(
                    leading: Checkbox(
                      value: todo.completed,
                      onChanged: (_) {
                        ref.read(todosProvider.notifier).toggleTodo(todo.id);
                      },
                    ),
                    title: Text(
                      todo.title,
                      style: TextStyle(
                        decoration: todo.completed
                            ? TextDecoration.lineThrough
                            : null,
                        color: todo.completed ? Colors.grey : null,
                      ),
                    ),
                    subtitle: todo.description.isNotEmpty
                        ? Text(
                            todo.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              decoration: todo.completed
                                  ? TextDecoration.lineThrough
                                  : null,
                              color: todo.completed ? Colors.grey : null,
                            ),
                          )
                        : null,
                    trailing: IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () {
                        context.pushNamed('edit', pathParameters: {'id': todo.id});
                      },
                    ),
                  ),
                ),
              );
            },
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red,
              ),
              const SizedBox(height: 16),
              Text('Error: $error'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ref.invalidate(todosProvider);
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pushNamed('add'),
        child: const Icon(Icons.add),
      ),
    );
  }

  String _getEmptyMessage(TodoFilter filter) {
    switch (filter) {
      case TodoFilter.all:
        return 'No todos yet!';
      case TodoFilter.active:
        return 'No active todos!';
      case TodoFilter.completed:
        return 'No completed todos!';
    }
  }
}
