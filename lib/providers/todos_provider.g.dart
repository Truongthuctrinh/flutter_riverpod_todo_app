// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'todos_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Main Todos Provider with Riverpod 3.0

@ProviderFor(Todos)
const todosProvider = TodosProvider._();

/// Main Todos Provider with Riverpod 3.0
final class TodosProvider extends $AsyncNotifierProvider<Todos, List<Todo>> {
  /// Main Todos Provider with Riverpod 3.0
  const TodosProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'todosProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$todosHash();

  @$internal
  @override
  Todos create() => Todos();
}

String _$todosHash() => r'0f44a23e59262958fa01cdda0d2aa57f9c14381a';

/// Main Todos Provider with Riverpod 3.0

abstract class _$Todos extends $AsyncNotifier<List<Todo>> {
  FutureOr<List<Todo>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Todo>>, List<Todo>>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<AsyncValue<List<Todo>>, List<Todo>>,
        AsyncValue<List<Todo>>,
        Object?,
        Object?>;
    element.handleValue(ref, created);
  }
}

/// Current filter provider

@ProviderFor(CurrentFilter)
const currentFilterProvider = CurrentFilterProvider._();

/// Current filter provider
final class CurrentFilterProvider
    extends $NotifierProvider<CurrentFilter, TodoFilter> {
  /// Current filter provider
  const CurrentFilterProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'currentFilterProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$currentFilterHash();

  @$internal
  @override
  CurrentFilter create() => CurrentFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TodoFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TodoFilter>(value),
    );
  }
}

String _$currentFilterHash() => r'e72984a0315d2339b039c89dc8c867b9db11e6db';

/// Current filter provider

abstract class _$CurrentFilter extends $Notifier<TodoFilter> {
  TodoFilter build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<TodoFilter, TodoFilter>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<TodoFilter, TodoFilter>, TodoFilter, Object?, Object?>;
    element.handleValue(ref, created);
  }
}

/// Filtered todos based on current filter

@ProviderFor(filteredTodos)
const filteredTodosProvider = FilteredTodosProvider._();

/// Filtered todos based on current filter

final class FilteredTodosProvider extends $FunctionalProvider<
        AsyncValue<List<Todo>>, List<Todo>, FutureOr<List<Todo>>>
    with $FutureModifier<List<Todo>>, $FutureProvider<List<Todo>> {
  /// Filtered todos based on current filter
  const FilteredTodosProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'filteredTodosProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$filteredTodosHash();

  @$internal
  @override
  $FutureProviderElement<List<Todo>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Todo>> create(Ref ref) {
    return filteredTodos(ref);
  }
}

String _$filteredTodosHash() => r'4f6a82dd0c97f274ce95839d5fa1b761a754ba21';

/// Count providers

@ProviderFor(todoCount)
const todoCountProvider = TodoCountProvider._();

/// Count providers

final class TodoCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  /// Count providers
  const TodoCountProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'todoCountProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$todoCountHash();

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    return todoCount(ref);
  }
}

String _$todoCountHash() => r'ab83832a36a8b13feda6b4546837feef7d42d673';

@ProviderFor(activeTodoCount)
const activeTodoCountProvider = ActiveTodoCountProvider._();

final class ActiveTodoCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  const ActiveTodoCountProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'activeTodoCountProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$activeTodoCountHash();

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    return activeTodoCount(ref);
  }
}

String _$activeTodoCountHash() => r'b94673798cc4cc23b597b325eb0d44ccf982ef53';

@ProviderFor(completedTodoCount)
const completedTodoCountProvider = CompletedTodoCountProvider._();

final class CompletedTodoCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  const CompletedTodoCountProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'completedTodoCountProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$completedTodoCountHash();

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    return completedTodoCount(ref);
  }
}

String _$completedTodoCountHash() =>
    r'0b6faa8507ca162ad1d5bd7395978161323f9186';

/// Find todo by ID

@ProviderFor(todoById)
const todoByIdProvider = TodoByIdFamily._();

/// Find todo by ID

final class TodoByIdProvider
    extends $FunctionalProvider<AsyncValue<Todo?>, Todo?, FutureOr<Todo?>>
    with $FutureModifier<Todo?>, $FutureProvider<Todo?> {
  /// Find todo by ID
  const TodoByIdProvider._(
      {required TodoByIdFamily super.from, required String super.argument})
      : super(
          retry: null,
          name: r'todoByIdProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$todoByIdHash();

  @override
  String toString() {
    return r'todoByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Todo?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Todo?> create(Ref ref) {
    final argument = this.argument as String;
    return todoById(
      ref,
      argument,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is TodoByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$todoByIdHash() => r'5ec21cdad74d5c92a965f45dce347165a4b54db2';

/// Find todo by ID

final class TodoByIdFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Todo?>, String> {
  const TodoByIdFamily._()
      : super(
          retry: null,
          name: r'todoByIdProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  /// Find todo by ID

  TodoByIdProvider call(
    String id,
  ) =>
      TodoByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'todoByIdProvider';
}
