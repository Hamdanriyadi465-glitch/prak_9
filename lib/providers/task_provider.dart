import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/task.dart';

class TaskProvider with ChangeNotifier {
  final client = Supabase.instance.client;
  List<Task> tasks = [];

  Future<void> fetchTasks() async {
    final response = await client.from('tasks').select();
    tasks = (response as List).map((e) => Task.fromJson(e)).toList();
    notifyListeners();
  }

  Future<void> addTask(String title) async {
    await client.from('tasks').insert({'title': title, 'is_completed': false});
    await fetchTasks();
  }

  Future<void> toggleTask(Task task) async {
    await client
        .from('tasks')
        .update({'is_completed': !task.isCompleted})
        .eq('id', task.id);
    await fetchTasks();
  }

  Future<void> deleteTask(String id) async {
    await client.from('tasks').delete().eq('id', id);
    await fetchTasks();
  }
}
