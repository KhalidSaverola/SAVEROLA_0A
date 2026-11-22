import 'package:flutter/material.dart';
import '../models/lab_task.dart';
import '../services/lab_task_service.dart';
import '../widgets/lab_task_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final LabTaskService _taskService = LabTaskService();
  late List<LabTask> _tasks;

  @override
  void initState() {
    super.initState();
    _tasks = _taskService.getInitialTasks();
  }

  void _handleToggle(String id) {
    setState(() {
      _tasks = _taskService.toggleTask(_tasks, id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 1A: File Structuring'),
      ),
      body: ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          final task = _tasks[index];
          return LabTaskTile(
            task: task,
            onChanged: () => _handleToggle(task.id),
          );
        },
      ),
    );
  }
}