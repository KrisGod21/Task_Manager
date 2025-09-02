import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'task.dart';

class TaskProvider with ChangeNotifier {
  final Box<Task> taskBox = Hive.box<Task>('tasks');

  List<Task> get tasks => taskBox.values.toList();

  void addTask(Task task) {
    taskBox.add(task);
    notifyListeners();
  }

  void updateTask(int index, Task task) {
    taskBox.putAt(index, task);
    notifyListeners();
  }

  void deleteTask(int index) {
    taskBox.deleteAt(index);
    notifyListeners();
  }
}
