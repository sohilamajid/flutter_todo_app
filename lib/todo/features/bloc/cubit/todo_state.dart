part of 'todo_cubit.dart';

@immutable
sealed class TodoState {}

final class TodoInitial extends TodoState {}

final class TodoLoading extends TodoState {}

final class TodoAdded extends TodoState {}

final class TodoDataLoaded extends TodoState {
  final List<TodoModel> tasks;
  TodoDataLoaded(this.tasks);
}

final class TodoUpdated extends TodoState {}

final class TodoDeleted extends TodoState {}

final class TodoFailure extends TodoState {
  final String errorMessage;
  TodoFailure(this.errorMessage);
}
