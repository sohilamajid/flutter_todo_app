import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:todo_app/todo/features/stateful/data/model/todo_model.dart';

class FirebaseTodoService{
  FirebaseTodoService._();

  static final FirebaseTodoService instance = FirebaseTodoService._();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static const String collectionPath = 'tasks';


  Future<bool> addTask(TodoModel task) async {
    try {
      await _firestore
          .collection(collectionPath)
          .doc(task.id)
          .set(task.toJson());
      return true;
    } on FirebaseException catch (e) {
      rethrow;
    }
  }

  Future<List<TodoModel>> loadTasks() async {
    try {
      QuerySnapshot querySnapshot =
      await _firestore.collection(collectionPath).orderBy('createdAt', descending: true).get();

      List<TodoModel> tasks = querySnapshot.docs.map((doc) {
        Map<String, dynamic> taskJson = Map.from(doc.data() as Map<String, dynamic>);
        taskJson['id'] = doc.id;
        return TodoModel.fromJson(taskJson);
      }).toList();

      return tasks;
    } on FirebaseException catch (e) {
      rethrow;
    }
  }

  Future<bool> updateTask(TodoModel task) async {
    try {
      await _firestore
          .collection(collectionPath)
          .doc(task.id)
          .update(task.toJson());
      return true;
    } on FirebaseException catch (e) {
      rethrow;
    }
  }

  Future<bool> deleteTask(String taskId) async {
    try {
      await _firestore
          .collection(collectionPath)
          .doc(taskId)
          .delete();
      return true;
    } on FirebaseException {
      return false;
    }
  }


}