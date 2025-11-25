import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/todo/core/resources/app_colors.dart';
import 'package:todo_app/todo/core/resources/app_text_style.dart';
import 'package:todo_app/todo/features/stateful/data/model/todo_model.dart';
import 'package:todo_app/todo/features/stateful/presentation/widgets/load_todo.dart';
import 'package:todo_app/todo/features/stateful/presentation/widgets/task_dialog.dart';
import 'package:todo_app/todo/services/firebase_todo_service.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  late Future<List<TodoModel>> _tasksFuture;

  @override
  void initState() {
    super.initState();
    _tasksFuture = FirebaseTodoService.instance.loadTasks();
  }

  void _refreshTasks() {
    setState(() {
      _tasksFuture = FirebaseTodoService.instance.loadTasks();
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        centerTitle: true,
        title: Text("To-Do List", style: AppTextStyle.whiteColor16Bold),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(CupertinoIcons.calendar, color: AppColors.whiteColor),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryColor,
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => TaskDialog(onSubmit: _refreshTasks,),
          );
        },
        child: Icon(Icons.add, color: AppColors.whiteColor),
      ),
      body: Container(
        margin: const EdgeInsets.all(10.0),
        child: FutureBuilder<List<TodoModel>>(
          future: _tasksFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            }
            final tasks = snapshot.data ?? [];
            if (tasks.isEmpty) {
              return const Center(child: Text("No tasks yet."));
            }
            return LoadTodo(tasks: tasks , onRefresh: _refreshTasks,);
          },
        ),
      ),
    );
  }
}
