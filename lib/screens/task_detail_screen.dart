import 'package:flutter/material.dart';
import '../models/task.dart';

enum TaskAction { update, delete }

class TaskActionResult {
  final TaskAction action;
  final Task? task;

  TaskActionResult.update(this.task) : action = TaskAction.update;
  TaskActionResult.delete() : action = TaskAction.delete, task = null;
}

class TaskDetailScreen extends StatefulWidget {
  final Task task;
  const TaskDetailScreen({super.key, required this.task});

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  late TextEditingController titleC;
  late TextEditingController descC;

  @override
  void initState() {
    super.initState();
    titleC = TextEditingController(text: widget.task.title);
    descC = TextEditingController(text: widget.task.description);
  }

  @override
  void dispose() {
    titleC.dispose();
    descC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Details'),
        actions: [
          IconButton(
            tooltip: 'Delete',
            icon: const Icon(Icons.delete),
            onPressed: () {
              Navigator.pop(context, TaskActionResult.delete());
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: titleC,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descC,
              maxLines: 4,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              title: const Text('Done'),
              value: widget.task.isDone,
              onChanged: (v) => setState(() => widget.task.isDone = v),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  final updated = Task(
                    id: widget.task.id,
                    title: titleC.text.trim(),
                    description: descC.text.trim(),
                    isDone: widget.task.isDone,
                  );
                  Navigator.pop(context, TaskActionResult.update(updated));
                },
                child: const Text('Update'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
