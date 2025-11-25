import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class TodoModel extends Equatable {
  final String id;
  final String taskName;
  final String taskDesc;
  final bool isCompleted;
  final DateTime createdAt;

  const TodoModel({
    required this.id,
    required this.taskName,
    required this.taskDesc,
    this.isCompleted = false,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'taskName': taskName,
      'taskDesc': taskDesc,
      'isCompleted': isCompleted,
      'createdAt': createdAt,
    };
  }

  factory TodoModel.fromJson(Map<String, dynamic> json) {
    return TodoModel(
      id: json['id'],
      taskName: json['taskName'],
      taskDesc: json['taskDesc'],
      isCompleted: json['isCompleted'] ?? false,
      createdAt: (json['createdAt'] as Timestamp).toDate(),
    );
  }

  @override
  List<Object?> get props => [id , taskName];
}
