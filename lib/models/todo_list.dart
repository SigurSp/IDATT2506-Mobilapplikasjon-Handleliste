import 'todo_item.dart';

/// Model class representing a to-do list
class TodoList {
  final String id;
  final String name;
  final List<TodoItem> items;

  /// Constructor for TodoList
  TodoList({required this.name, List<TodoItem>? items, String? id})
    : id = id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      items = items ?? [];

  /// Converts the TodoList instance to a JSON-compatible map
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'items': items.map((i) => i.toJson()).toList(),
  };

  /// Factory constructor to create a TodoList instance from a JSON map
  factory TodoList.fromJson(Map<String, dynamic> json) => TodoList(
    id: json['id'],
    name: json['name'],
    items: (json['items'] as List).map((i) => TodoItem.fromJson(i)).toList(),
  );
}
