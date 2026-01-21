import 'package:flutter/material.dart';

class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  final TextEditingController _controller = TextEditingController();

  void _saveTask() {
    final taskTitle = _controller.text.trim();

    if (taskTitle.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Task name cannot be empty'),
        ),
      );
      return;
    }

    Navigator.pop(context, taskTitle);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text('Add Task',style: TextStyle(color: Colors.white),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Task name',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _saveTask(),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _saveTask,
              style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 108, 221, 111),),
              child: const Text('Save', style: TextStyle(color: Colors.white),),
              
            ),
          ],
        ),
      ),
    );
  }
}
