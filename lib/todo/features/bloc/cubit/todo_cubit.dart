import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:meta/meta.dart';
import 'package:todo_app/todo/services/firebase_todo_service.dart';
import '../../stateful/data/model/todo_model.dart';
part 'todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit() : super(TodoInitial());

  Future<void> loadTodos() async {
    emit(TodoLoading());
    try {
      final task = await FirebaseTodoService.instance.loadTasks();
      emit(TodoDataLoaded(task));
    } on FirebaseException catch (e) {
      emit(TodoFailure(e.message ?? 'Unable to load todos'));
    }
  }

  Future<void> addTodoTask(String taskName, String taskDesc) async {
    final id = FirebaseFirestore.instance.collection('tasks').doc().id;
    TodoModel task = TodoModel(
      id: id,
      taskName: taskName,
      taskDesc: taskDesc,
      createdAt: DateTime.now(),
    );
    emit(TodoLoading());
    try {
      await FirebaseTodoService.instance.addTask(task);
      await loadTodos();
      // emit(TodoAdded());
    } on FirebaseException catch (e) {
      emit(TodoFailure(e.message ?? 'Failed to add task'));
    }
  }

  Future<void> updateTodoTask(
    String taskName,
    String taskDesc,
    String id,
  ) async {
    TodoModel task = TodoModel(
      id: id,
      taskName: taskName,
      taskDesc: taskDesc,
      createdAt: DateTime.now(),
    );
    emit(TodoLoading());
    try {
      await FirebaseTodoService.instance.updateTask(task);
      await loadTodos();
      // emit(TodoUpdated());
    } on FirebaseException catch (e) {
      emit(TodoFailure(e.message ?? 'Failed to add task'));
    }
  }

  Future<bool> deleteTask (String id) async{
    emit(TodoLoading());
    bool success = await FirebaseTodoService.instance.deleteTask(id);
    if (success) {
      emit(TodoDeleted());
      await loadTodos();
    } else {
      emit(TodoFailure("Failed to delete task"));
    }
    return success;
  }
}
