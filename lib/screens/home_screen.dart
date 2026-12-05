import 'package:flutter/material.dart';
import '../constants.dart';
import '../models/lab_task.dart';
import '../services/lab_task_service.dart';
import '../widgets/lab_task_tile.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final LabTaskService _taskService = LabTaskService();
  late List<LabTask> _tasks;
  int _selectedIndex = 0;

  final List<String> _titles = [
    APP_NAME,
    'Notifications',
    'Lab Tasks',
    'Profile',
  ];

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
    final List<Widget> screens = [
      NewsfeedScreen(),
      const NotificationScreen(),
      ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          final task = _tasks[index];
          return LabTaskTile(
            task: task,
            onChanged: () => _handleToggle(task.id),
          );
        },
      ),
      const Center(
        child: Text(
          'Profile Screen',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        backgroundColor: APP_PRIMARY,
        foregroundColor: APP_TEXT_WHITE,
      ),
      body: screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: APP_PRIMARY,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Feed'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Alerts'),
          BottomNavigationBarItem(icon: Icon(Icons.checklist), label: 'Tasks'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}