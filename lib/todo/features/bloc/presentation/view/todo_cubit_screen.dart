import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/todo/core/resources/app_colors.dart';
import 'package:todo_app/todo/core/resources/app_text_style.dart';
import 'package:todo_app/todo/features/bloc/cubit/todo_cubit.dart';
import 'package:todo_app/todo/features/bloc/presentation/widgets/load_cubit_todo.dart';
import 'package:todo_app/todo/features/bloc/presentation/widgets/task_cubit_dialog.dart';

class TodoCubitScreen extends StatelessWidget {
  const TodoCubitScreen({super.key});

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
            builder: (context) => TaskCubitDialog(),
          );
        },
        child: Icon(Icons.add, color: AppColors.whiteColor),
      ),
      body: BlocBuilder<TodoCubit, TodoState>(
        builder: (context, state) {
          if (state is TodoLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is TodoDataLoaded) {
            if (state.tasks.isEmpty) {
              return const Center(child: Text("No tasks yet."));
            }
            return Container(
              margin: EdgeInsets.all(10),
                child: LoadCubitTodo(tasks: state.tasks));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
