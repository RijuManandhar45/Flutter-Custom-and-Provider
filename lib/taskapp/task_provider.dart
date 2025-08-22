import 'package:flutter/material.dart';

class TaskProvider with ChangeNotifier {
  final TextEditingController taskController = TextEditingController();

  final List<String> _todoList = [];
  final List<String> _completedTask = [];
  List<String> get todoList => _todoList;
  List<String> get completedTask => _completedTask;

  void addToDo(String task) {
    _todoList.add(task);
    notifyListeners();
  }

  void addCompleted(String task) {
    _completedTask.add(task);
    _todoList.remove(task);

    notifyListeners();
  }
}
