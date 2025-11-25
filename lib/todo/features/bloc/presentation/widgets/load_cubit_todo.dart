import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo_app/todo/core/resources/app_colors.dart';
import 'package:todo_app/todo/core/resources/app_text_style.dart';
import 'package:todo_app/todo/features/bloc/presentation/widgets/delete_cubit_dialog.dart';
import 'package:todo_app/todo/features/bloc/presentation/widgets/task_cubit_dialog.dart';
import 'package:todo_app/todo/features/stateful/data/model/todo_model.dart';

class LoadCubitTodo extends StatelessWidget {
  const LoadCubitTodo({super.key, required this.tasks});

  final List<TodoModel> tasks;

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
                          TaskCubitDialog(task: task),
                    );
                  } else if (value == 'delete') {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return DeleteCubitDialog(task: task);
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
