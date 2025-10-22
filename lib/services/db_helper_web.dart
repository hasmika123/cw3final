// Web implementation of DBHelper using window.localStorage
import 'dart:convert';
import 'dart:html' as html;

import '../models/task.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static const _storageKey = 'tasks_storage_v1';

  List<Task> _readAll() {
    final raw = html.window.localStorage[_storageKey];
    if (raw == null) return [];
    try {
      final list = json.decode(raw) as List<dynamic>;
      return list.map((e) => Task.fromMap(Map<String, dynamic>.from(e))).toList();
    } catch (_) {
      return [];
    }
  }

  Future<int> insertTask(Task task) async {
    final tasks = _readAll();
    final nextId = (tasks.isEmpty) ? 1 : (tasks.map((t) => t.id ?? 0).reduce((a, b) => a > b ? a : b) + 1);
    task.id = nextId;
    tasks.insert(0, task);
    html.window.localStorage[_storageKey] = json.encode(tasks.map((t) => t.toMap()).toList());
    return task.id!;
  }

  Future<List<Task>> getTasks() async {
    return _readAll();
  }

  Future<int> updateTask(Task task) async {
    final tasks = _readAll();
    final idx = tasks.indexWhere((t) => t.id == task.id);
    if (idx == -1) return 0;
    tasks[idx] = task;
    html.window.localStorage[_storageKey] = json.encode(tasks.map((t) => t.toMap()).toList());
    return 1;
  }

  Future<int> deleteTask(int id) async {
    final tasks = _readAll();
    tasks.removeWhere((t) => t.id == id);
    html.window.localStorage[_storageKey] = json.encode(tasks.map((t) => t.toMap()).toList());
    return 1;
  }
}
