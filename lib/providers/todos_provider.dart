import 'dart:convert';
import 'dart:developer' as developer;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/todo.dart';

part 'todos_provider.g.dart';

const _uuid = Uuid();
const _storageKey = 'todos_storage';

/// Main Todos Provider with Riverpod 3.0
@riverpod
class Todos extends _$Todos {
  SharedPreferences? _prefs;

  @override
  Future<List<Todo>> build() async {
    // Initialize and load todos from storage
    _prefs = await SharedPreferences.getInstance();
    return _loadTodos();
  }

  /// Load todos from local storage
  List<Todo> _loadTodos() {
    final todosJson = _prefs?.getString(_storageKey);
    if (todosJson == null || todosJson.isEmpty) {
      return [];
    }

    try {
      final List<dynamic> decoded = jsonDecode(todosJson);
      return decoded.map((json) => Todo.fromJson(json)).toList();
    } catch (e, stackTrace) {
      developer.log(
        'Error loading todos',
        error: e,
        stackTrace: stackTrace,
        name: 'TodosProvider',
      );
      return [];
    }
  }

  /// Save todos to local storage
  Future<void> _saveTodos(List<Todo> todos) async {
    try {
      final todosJson = jsonEncode(
        todos.map((todo) => todo.toJson()).toList(),
      );
      await _prefs?.setString(_storageKey, todosJson);
    } catch (e, stackTrace) {
      developer.log(
        'Error saving todos',
        error: e,
        stackTrace: stackTrace,
        name: 'TodosProvider',
      );
      rethrow;
    }
  }

  /// Add a new todo
  Future<void> addTodo({
    required String title,
    String description = '',
  }) async {
    final currentState = await future;
    final newTodo = Todo(
      id: _uuid.v4(),
      title: title,
      description: description,
      createdAt: DateTime.now(),
    );

    final updatedTodos = [...currentState, newTodo];
    state = AsyncValue.data(updatedTodos);
    await _saveTodos(updatedTodos);
  }

  /// Update an existing todo
  Future<void> updateTodo(Todo updatedTodo) async {
    final currentState = await future;
    final updatedTodos = [
      for (final todo in currentState)
        if (todo.id == updatedTodo.id) updatedTodo else todo,
    ];

    state = AsyncValue.data(updatedTodos);
    await _saveTodos(updatedTodos);
  }

  /// Toggle todo completion status
  Future<void> toggleTodo(String id) async {
    final currentState = await future;
    final updatedTodos = [
      for (final todo in currentState)
        if (todo.id == id)
          todo.copyWith(completed: !todo.completed)
        else
          todo,
    ];

    state = AsyncValue.data(updatedTodos);
    await _saveTodos(updatedTodos);
  }

  /// Delete a todo
  Future<void> deleteTodo(String id) async {
    final currentState = await future;
    final updatedTodos = currentState.where((todo) => todo.id != id).toList();

    state = AsyncValue.data(updatedTodos);
    await _saveTodos(updatedTodos);
  }

  /// Clear all completed todos
  Future<void> clearCompleted() async {
    final currentState = await future;
    final updatedTodos =
        currentState.where((todo) => !todo.completed).toList();

    state = AsyncValue.data(updatedTodos);
    await _saveTodos(updatedTodos);
  }

  /// Toggle all todos completion status
  Future<void> toggleAll() async {
    final currentState = await future;
    final allCompleted = currentState.every((todo) => todo.completed);

    final updatedTodos = [
      for (final todo in currentState)
        todo.copyWith(completed: !allCompleted),
    ];

    state = AsyncValue.data(updatedTodos);
    await _saveTodos(updatedTodos);
  }
}

/// Filter enum for todos
enum TodoFilter { all, active, completed }

/// Current filter provider
@riverpod
class CurrentFilter extends _$CurrentFilter {
  @override
  TodoFilter build() => TodoFilter.all;

  void setFilter(TodoFilter filter) {
    state = filter;
  }
}

/// Filtered todos based on current filter
@riverpod
Future<List<Todo>> filteredTodos(Ref ref) async {
  final TodoFilter filter = ref.watch(currentFilterProvider);
  final todos = await ref.watch(todosProvider.future);

  return switch (filter) {
    TodoFilter.all => todos,
    TodoFilter.active => todos.where((todo) => !todo.completed).toList(),
    TodoFilter.completed => todos.where((todo) => todo.completed).toList(),
  };
}

/// Count providers
@riverpod
Future<int> todoCount(Ref ref) async {
  final todos = await ref.watch(todosProvider.future);
  return todos.length;
}

@riverpod
Future<int> activeTodoCount(Ref ref) async {
  final todos = await ref.watch(todosProvider.future);
  return todos.where((todo) => !todo.completed).length;
}

@riverpod
Future<int> completedTodoCount(Ref ref) async {
  final todos = await ref.watch(todosProvider.future);
  return todos.where((todo) => todo.completed).length;
}

/// Find todo by ID
@riverpod
Future<Todo?> todoById(Ref ref, String id) async {
  final todos = await ref.watch(todosProvider.future);
  try {
    return todos.firstWhere((todo) => todo.id == id);
  } catch (e) {
    return null;
  }
}
