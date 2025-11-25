import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo_app/todo/core/resources/app_colors.dart';
import 'package:todo_app/todo/core/resources/app_text_style.dart';
import 'package:todo_app/todo/core/utils/context_extension.dart';
import 'package:todo_app/todo/features/stateful/data/model/todo_model.dart';
import 'package:todo_app/todo/services/firebase_todo_service.dart';

class TaskDialog extends StatefulWidget {
  final TodoModel? task;
  final VoidCallback onSubmit;
  const TaskDialog({super.key, this.task, required this.onSubmit});

  @override
  State<TaskDialog> createState() => _TaskDialogState();
}

class _TaskDialogState extends State<TaskDialog> {
  late TextEditingController _titleController = TextEditingController();
  late TextEditingController _descriptionController = TextEditingController();

  bool get isEditMode => widget.task != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.task?.taskName ?? "",
    );
    _descriptionController = TextEditingController(
      text: widget.task?.taskDesc ?? "",
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      title: Text(
        isEditMode ? "Update Task" : "New Task",
        style: AppTextStyle.primaryColor14Medium,
        textAlign: TextAlign.center,
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _titleController,
            decoration: InputDecoration(
              labelText: "Task",
              prefixIcon: Icon(
                CupertinoIcons.square_list,
                color: AppColors.lightBrownColor,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          ),
          SizedBox(height: 15.h),
          TextField(
            controller: _descriptionController,
            maxLines: 3,
            decoration: InputDecoration(
              labelText: "Description",
              prefixIcon: Icon(
                CupertinoIcons.bubble_left_bubble_right,
                color: AppColors.lightBrownColor,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          style: ButtonStyle(
            backgroundColor: WidgetStatePropertyAll(Colors.grey),
          ),
          child: Text("Cancel", style: TextStyle(color: AppColors.whiteColor)),
        ),
        ElevatedButton(
          onPressed: () async {
            final title = _titleController.text.trim();
            final desc = _descriptionController.text.trim();

            if (title.isEmpty) {
              context.showSnackBar("Task name cannot be empty");
              return;
            }

            if (isEditMode) {
              final updatedTask = TodoModel(
                id: widget.task?.id ?? "",
                taskName: title,
                taskDesc: desc,
                createdAt: DateTime.now(),
              );
              await FirebaseTodoService.instance.updateTask(updatedTask);
              context.showSnackBar("Task updated successfully");
            } else {
              final id = FirebaseFirestore.instance.collection('tasks').doc().id;
              TodoModel newTask = TodoModel(
                id: id,
                taskName: title,
                taskDesc: desc,
                createdAt: DateTime.now(),
              );
              await FirebaseTodoService.instance.addTask(newTask);
              context.showSnackBar("Task added successfully");
            }

            widget.onSubmit();
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
          ),
          child: Text(
            isEditMode ? "Update" : "Save",
            style: AppTextStyle.whiteColor16Bold,
          ),
        ),
      ],
    );
  }
}
