import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../view_model/providers/task_provider.dart';
import 'task_item_card.dart';

class DailyTasksSection extends StatelessWidget {
  const DailyTasksSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header - Static
          const _TaskHeader(),
          const SizedBox(height: 20),

          // Task List - Granular updates
          const _TaskListContent(),
        ],
      ),
    );
  }
}

class _TaskHeader extends StatelessWidget {
  const _TaskHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Daily Tasks',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Colors.black87,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Manage your learning goals',
          style: TextStyle(
            fontSize: 15,
            color: Colors.black.withOpacity(0.6),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _TaskListContent extends StatelessWidget {
  const _TaskListContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Selector<TaskProvider, ({bool isLoading, bool hasError, int taskCount, String? error})>(
      selector: (_, provider) => (
        isLoading: provider.isLoading,
        hasError: provider.errorMessage != null,
        taskCount: provider.tasks.length,
        error: provider.errorMessage,
      ),
      builder: (context, data, _) {
        if (data.isLoading && data.taskCount == 0) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(32.0),
              child: CircularProgressIndicator(color: Color(0xFF635BFF)),
            ),
          );
        }

        if (data.hasError && data.taskCount == 0) {
          return Center(
            child: Text(
              'Error: ${data.error}',
              style: const TextStyle(color: Colors.red),
            ),
          );
        }

        if (data.taskCount == 0) {
          return const _EmptyTasksPlaceholder();
        }

        return const _TaskListView();
      },
    );
  }
}

class _TaskListView extends StatelessWidget {
  const _TaskListView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Only listen to the list itself
    final tasks = context.select<TaskProvider, List>((p) => p.tasks);

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return TaskItemCard(
          key: ValueKey(task.id),
          task: task,
          onToggle: (val) {
            if (val == true) {
              context.read<TaskProvider>().deleteTask(task.id);
            }
          },
        );
      },
    );
  }
}

class _EmptyTasksPlaceholder extends StatelessWidget {
  const _EmptyTasksPlaceholder({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          Icon(
            Icons.task_alt_rounded,
            size: 48,
            color: Colors.black.withOpacity(0.1),
          ),
          const SizedBox(height: 12),
          Text(
            'No tasks for today',
            style: TextStyle(
              color: Colors.black.withOpacity(0.4),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
