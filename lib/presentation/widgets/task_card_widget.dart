import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/enums.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/task_model.dart';
import '../../business_logic/task_cubit.dart';
import 'add_task_form.dart';

class TaskCardWidget extends StatelessWidget {
  final TaskModel task;

  const TaskCardWidget({super.key, required this.task});

  Color _getPriorityColor(BuildContext context, TaskPriority priority) {
    switch (priority) {
      case TaskPriority.alta:
        return AppColors.priorityHigh;
      case TaskPriority.media:
        return AppColors.priorityMedium;
      case TaskPriority.baja:
        return AppColors.priorityLow;
    }
  }

  Color _getBgColor(BuildContext context, TaskPriority priority) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    switch (priority) {
      case TaskPriority.alta:
        return AppColors.priorityHighTint(isDark);
      case TaskPriority.media:
        return AppColors.priorityMediumTint(isDark);
      case TaskPriority.baja:
        return AppColors.priorityLowTint(isDark);
    }
  }

  @override
  Widget build(BuildContext context) {
    final priorityColor = _getPriorityColor(context, task.priority);
    final bgColor = _getBgColor(context, task.priority);

    String timeText = '';
    if (task.startTime != null || task.endTime != null) {
      final start = task.startTime?.format(context) ?? '--:--';
      final end = task.endTime?.format(context) ?? '--:--';
      timeText = '$start - $end';
    }

    return Dismissible(
      key: Key(task.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) {
        context.read<TaskCubit>().deleteTask(task.id);
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.redAccent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Icon(Icons.delete_sweep, color: Colors.white, size: 30),
      ),
      child: GestureDetector(
        onTap: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => AddTaskForm(taskToEdit: task),
          );
        },
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
          decoration: BoxDecoration(
            color: Theme.of(context).cardTheme.color,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  Container(
                    width: 5,
                    decoration: BoxDecoration(
                      color: priorityColor,
                    ),
                  ),
                  Expanded(
                    child: Container(
                      color: task.isCompleted ? Colors.transparent : bgColor,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    task.title,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                                      color: task.isCompleted
                                          ? AppColors.taskCompleted
                                          : Theme.of(context).colorScheme.onSurface,
                                    ),
                                  ),
                                  if (timeText.isNotEmpty)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.access_time_rounded,
                                            size: 14,
                                            color: Theme.of(context).colorScheme.primary.withOpacity(0.7),
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            timeText,
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: Theme.of(context).colorScheme.primary.withOpacity(0.8),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  if (task.description.isNotEmpty)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 6),
                                      child: Text(
                                        task.description,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            Transform.scale(
                              scale: 1.2,
                              child: Checkbox(
                                value: task.isCompleted,
                                activeColor: AppColors.primary,
                                checkColor: Colors.white,
                                onChanged: (_) {
                                  context.read<TaskCubit>().toggleTaskStatus(task.id);
                                },
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                side: BorderSide(
                                  color: task.isCompleted ? AppColors.primary : Colors.grey.shade400,
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
