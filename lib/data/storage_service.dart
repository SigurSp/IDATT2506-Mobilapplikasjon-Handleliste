import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../models/todo_list.dart';

/// A service for storing and retrieving TodoLists from local storage.
class StorageService {
  static final StorageService _instance = StorageService._();

  factory StorageService() => _instance;

  StorageService._();

  /// Get the file path for a given list ID.
  Future<String> _filePath(String listId) async {
    final dir = await getApplicationDocumentsDirectory();
    return '${dir.path}/list_$listId.json';
  }

  /// Save a TodoList to local storage.
  Future<void> saveList(TodoList list) async {
    final file = File(await _filePath(list.id));
    await file.writeAsString(jsonEncode(list.toJson()));
  }

  /// Load all TodoLists from local storage.
  Future<List<TodoList>> loadAllLists() async {
    final dir = await getApplicationDocumentsDirectory();
    final files = dir.listSync().where((f) => f.path.endsWith('.json'));
    final lists = <TodoList>[];
    for (var file in files) {
      try {
        final json = jsonDecode(await File(file.path).readAsString());
        lists.add(TodoList.fromJson(json));
      } catch (_) {}
    }
    if (lists.isEmpty) {
      final defaultList = TodoList(name: 'Dagligvarer');
      await saveList(defaultList);
      lists.add(defaultList);
    }
    lists.sort((a, b) => a.name.compareTo(b.name));
    return lists;
  }

  /// Delete a TodoList from local storage.
  Future<void> deleteList(String listId) async {
    final file = File(await _filePath(listId));
    if (await file.exists()) await file.delete();
  }
}
