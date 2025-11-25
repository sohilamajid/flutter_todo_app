import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/todo/core/resources/app_colors.dart';
import 'package:todo_app/todo/core/resources/app_text_style.dart';
import 'package:todo_app/todo/core/utils/context_extension.dart';
import 'package:todo_app/todo/features/bloc/cubit/todo_cubit.dart';
import 'package:todo_app/todo/features/stateful/data/model/todo_model.dart';

class DeleteCubitDialog extends StatelessWidget {
  const DeleteCubitDialog({super.key, required this.task});

  final TodoModel task;

  @override
  Widget build(BuildContext context) {
    return BlocListener<TodoCubit, TodoState>(
      listener: (context, state) {
        if (state is TodoDeleted) {
          context.showSnackBar("Task deleted successfully");
          Navigator.pop(context);
        }
        if (state is TodoFailure) {
          context.showSnackBar(state.errorMessage);
        }
      },
      child: AlertDialog(
        title: Text(
          "Delete Task",
          style: AppTextStyle.primaryColor14Medium,
          textAlign: TextAlign.center,
        ),
        content: const Text("Are you sure you want to delete this task?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Colors.grey),
            ),
            child: Text(
                "Cancel", style: TextStyle(color: AppColors.whiteColor)),
          ),
          TextButton(
            onPressed: () async {
              context.read<TodoCubit>().deleteTask(task.id);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
            ),
            child: Text(
                "Delete", style: TextStyle(color: AppColors.whiteColor)),
          ),
        ],
      ),
    );
  }
}