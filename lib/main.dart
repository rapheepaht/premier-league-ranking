import 'package:flutter/material.dart';
import 'package:task_manager/basic_dismissible_example.dart';
import 'screen/TaskListScreen.dart';
import 'screen/dismissible_with_confirm.dart';
import 'basic_reorderable_example.dart';
import 'custom_drag_handle.dart';
void main() {
  runApp(const TaskManagerApp());
}

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const CustomDragHandleExample(),
    );
  }
}