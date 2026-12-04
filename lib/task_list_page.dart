import 'package:flutter/material.dart';
import 'task.dart';

class TaskListPage extends StatefulWidget {
  final List<Task> tasks;

  const TaskListPage({super.key, required this.tasks});

  @override
  State<TaskListPage> createState() => _TaskListPageState();
}

class _TaskListPageState extends State<TaskListPage> {

  int get pendingMinutes {
    int total = 0;
    for (final t in widget.tasks) {
      if (!t.done) {
        total += t.minutes;
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.teal.shade50,
            child: Text(
              'Pending time: $pendingMinutes min',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
          ),
          Expanded(
            child: widget.tasks.isEmpty
                ? const Center(child: Text('No tasks yet'))
                : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: widget.tasks.length,
              itemBuilder: (context, i) {
                final task = widget.tasks[i];
                return Card(
                  child: ListTile(
                    leading: Checkbox(
                      value: task.done,
                      onChanged: (value) {
                        setState(() {
                          task.done = value!;
                        });
                      },
                    ),
                    title: Text(
                      task.name,
                      style: TextStyle(
                        decoration: task.done
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    subtitle: Text('${task.type} • ${task.minutes} min'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Chip(
                          label: Text(
                            task.priority,
                            style: const TextStyle(color: Colors.white),
                          ),
                          backgroundColor: priorityColor(task.priority),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              widget.tasks.removeAt(i);
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}