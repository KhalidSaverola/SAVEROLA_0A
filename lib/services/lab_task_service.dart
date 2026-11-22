import '../models/lab_task.dart';

class LabTaskService {
  List<LabTask> getInitialTasks() {
    return const [
      LabTask(
        id: '1',
        title: 'Separate data models into lib/models/',
        patternLayer: 'Model',
        isCompleted: true,
      ),
      LabTask(
        id: '2',
        title: 'Encapsulate logic in lib/services/',
        patternLayer: 'Service',
      ),
      LabTask(
        id: '3',
        title: 'Build reusable UI in lib/widgets/',
        patternLayer: 'Widget',
      ),
      LabTask(
        id: '4',
        title: 'Assemble screen view in lib/screens/',
        patternLayer: 'Screen',
      ),
    ];
  }

  List<LabTask> toggleTask(List<LabTask> tasks, String id) {
    return tasks
        .map(
          (task) => task.id == id
              ? task.copyWith(isCompleted: !task.isCompleted)
              : task,
        )
        .toList();
  }
}