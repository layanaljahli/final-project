import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/task_tile.dart';
import 'add_task_screen.dart';
import 'login_screen.dart';
import 'task_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Task> tasks = [
    Task(id: '1', title: 'Study Flutter', description: 'Finish UI screens'),
    Task(id: '2', title: 'Workout', description: '30 minutes'),
  ];

  void _addTask(Task task) {
    setState(() => tasks.add(task));
  }

  void _updateTask(Task updated) {
    final index = tasks.indexWhere((t) => t.id == updated.id);
    if (index != -1) {
      setState(() => tasks[index] = updated);
    }
  }

  void _deleteTask(String id) {
    setState(() => tasks.removeWhere((t) => t.id == id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF2A1B3),
        centerTitle: true,

        title: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: const [
            Text(
              'CheckIt',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            SizedBox(width: 4),
            Padding(
              padding: EdgeInsets.only(bottom: 1),
              child: Text(
                'By Lulu',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFF2A1B3),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          final newTask = await Navigator.push<Task>(
            context,
            MaterialPageRoute(builder: (_) => const AddTaskScreen()),
          );
          if (newTask != null) _addTask(newTask);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: tasks.isEmpty
            ? const Center(child: Text('No tasks yet. Add one!'))
            : ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, i) {
                  final task = tasks[i];
                  return TaskTile(
                    task: task,
                    onTap: () async {
                      final result = await Navigator.push<TaskActionResult>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TaskDetailScreen(task: task),
                        ),
                      );

                      if (result == null) return;

                      if (result.action == TaskAction.update) {
                        _updateTask(result.task!);
                      } else if (result.action == TaskAction.delete) {
                        _deleteTask(task.id);
                      }
                    },
                    onChanged: (val) {
                      setState(() => task.isDone = val ?? false);
                    },
                  );
                },
              ),
      ),
    );
  }
}
