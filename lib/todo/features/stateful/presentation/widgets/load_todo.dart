import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo_app/todo/core/resources/app_colors.dart';
import 'package:todo_app/todo/core/resources/app_text_style.dart';
import 'package:todo_app/todo/features/stateful/data/model/todo_model.dart';
import 'package:todo_app/todo/features/stateful/presentation/widgets/delete_dialog.dart';
import 'package:todo_app/todo/features/stateful/presentation/widgets/task_dialog.dart';

class LoadTodo extends StatelessWidget {
  const LoadTodo({super.key, required this.tasks, required this.onRefresh});

  final List<TodoModel> tasks;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return Container(
          height: 100.h,
          margin: const EdgeInsets.only(bottom: 10.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15.0),
            color: AppColors.whiteColor,
            boxShadow: [
              BoxShadow(
                color: AppColors.greyColor,
                blurRadius: 5.0,
                offset: const Offset(0, 5), // shadow direction: bottom right
              ),
            ],
          ),
          child: Card(
            child: ListTile(
              leading: Padding(
                padding: const EdgeInsets.only(top: 15.0),
                child: CircleAvatar(
                  radius: 6.r,
                  backgroundColor: AppColors.lightBrownColor,
                ),
              ),
              title: Text(
                task.taskName,
                style: AppTextStyle.primaryColor14Medium,
              ),
              subtitle: Text(task.taskDesc),
              isThreeLine: true,
              trailing: PopupMenuButton<String>(
                onSelected: (value) async {
                  if (value == 'edit') {
                    showDialog(
                      context: context,
                      builder:
                          (context) =>
                              TaskDialog(task: task, onSubmit: onRefresh),
                    );
                  } else if (value == 'delete') {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return DeleteDialog(task: task, onRefresh: onRefresh);
                      },
                    );
                  }
                },
                itemBuilder:
                    (BuildContext context) => [
                      const PopupMenuItem(value: 'edit', child: Text('Edit')),
                      const PopupMenuItem(
                        value: 'delete',
                        child: Text('Delete'),
                      ),
                    ],
              ),
            ),
          ),
        );
      },
    );
  }
}
