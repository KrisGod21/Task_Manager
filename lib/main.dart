import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'notification_service.dart';

import 'package:provider/provider.dart';
import 'task.dart';
import 'task_provider.dart';
import 'task_list_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(TaskAdapter());
  await Hive.openBox<Task>('tasks');
await NotificationService.init();

  runApp(
    ChangeNotifierProvider(
      create: (_) => TaskProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: TaskListPage(),
       debugShowCheckedModeBanner: false,
    );
  }
}

