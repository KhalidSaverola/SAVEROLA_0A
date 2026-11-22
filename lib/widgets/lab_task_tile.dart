import 'package:flutter/material.dart';
import '../models/lab_task.dart';

class LabTaskTile extends StatelessWidget {
  final LabTask task;
  final VoidCallback onChanged;

  const LabTaskTile({
    super.key,
    required this.task,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: CheckboxListTile(
        value: task.isCompleted,
        onChanged: (_) => onChanged(),
        title: Text(task.title),
        subtitle: Text('Layer: ${task.patternLayer}'),
      ),
    );
  }
}