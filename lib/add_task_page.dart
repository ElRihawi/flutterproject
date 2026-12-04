import 'package:flutter/material.dart';
import 'task.dart';
import 'task_list_page.dart';

class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _minutesController = TextEditingController();

  final List<Task> _tasks = [];
  final List<String> _priorities = ['High', 'Medium', 'Low'];
  final List<String> _types = ['Study', 'Homework', 'Exam'];

  String _priority = 'Medium';
  String _type = 'Study';

  @override
  void dispose() {
    _nameController.dispose();
    _minutesController.dispose();
    super.dispose();
  }


  int get pendingMinutes {
    int total = 0;
    for (final t in _tasks) {
      if (!t.done) {
        total += t.minutes;
      }
    }
    return total;
  }

  void addTask() {
    final name = _nameController.text.trim();
    final minutes = int.tryParse(_minutesController.text.trim()) ?? 0;

    if (name.isEmpty || minutes <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a name and minutes')),
      );
      return;
    }

    setState(() {
      _tasks.add(Task(name, minutes, _priority, _type));
      _nameController.clear();
      _minutesController.clear();
    });
  }

  Future<void> openList() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TaskListPage(tasks: _tasks)),
    );
    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Study Planner'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Text field: اسم المهمة
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Task name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Text field:
            TextField(
              controller: _minutesController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Minutes',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Dropdown:
            DropdownButton<String>(
              value: _priority,
              items: _priorities
                  .map(
                    (p) => DropdownMenuItem(
                  value: p,
                  child: Text(p, style: TextStyle(color: priorityColor(p))),
                ),
              )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _priority = value!;
                });
              },
            ),
            const SizedBox(height: 16),

            // Radio:
            Wrap(
              alignment: WrapAlignment.center,
              children: _types
                  .map(
                    (t) => Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Radio<String>(
                      value: t,
                      groupValue: _type,
                      onChanged: (value) {
                        setState(() {
                          _type = value!;
                        });
                      },
                    ),
                    Text(t),
                  ],
                ),
              )
                  .toList(),
            ),
            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: addTask,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
              ),
              child: const Text('Add task'),
            ),
            const SizedBox(height: 24),


            Text(
              'Pending time: $pendingMinutes min',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 8),
            Text('Tasks added: ${_tasks.length}'),
            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _tasks.isEmpty ? null : openList,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
              ),
              child: const Text('Go to task list'),
            ),
          ],
        ),
      ),
    );
  }
}