import 'package:flutter/material.dart';
import 'package:todo_app/todo/core/resources/app_colors.dart';
import 'package:todo_app/todo/core/resources/app_text_style.dart';
import 'package:todo_app/todo/core/utils/context_extension.dart';
import 'package:todo_app/todo/features/stateful/data/model/todo_model.dart';
import 'package:todo_app/todo/services/firebase_todo_service.dart';

class DeleteDialog extends StatelessWidget {
  const DeleteDialog({super.key, required this.task, required this.onRefresh});

  final TodoModel task;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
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
          child: Text("Cancel", style: TextStyle(color: AppColors.whiteColor)),
        ),
        TextButton(
          onPressed: () async {
            bool success = await FirebaseTodoService.instance.deleteTask(
              task.id,
            );
            Future.delayed(const Duration(seconds: 0), () {
              if (success) {
                context.showSnackBar("Task deleted successfully");
                onRefresh();
              } else {
                context.showSnackBar("Failed to delete task");
              }
              Navigator.pop(context);
            });
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
          ),
          child: Text("Delete", style: TextStyle(color: AppColors.whiteColor)),
        ),
      ],
    );
  }
}