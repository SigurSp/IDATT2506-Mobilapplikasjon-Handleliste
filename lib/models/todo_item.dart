import 'package:uuid/uuid.dart';

/// Model class representing a to-do item.
class TodoItem {
  final String id;
  final String text;
  final bool done;
  final int order;

  /// Creates a new [TodoItem].
  TodoItem({
    required this.text,
    this.done = false,
    required this.order,
    String? id,
  }) : id = id ?? const Uuid().v4();

  /// Creates a copy of this [TodoItem] with the given fields replaced by new values.
  TodoItem copyWith({bool? done, int? order}) => TodoItem(
    id: id,
    text: text,
    done: done ?? this.done,
    order: order ?? this.order,
  );

  /// Converts this [TodoItem] to a JSON representation.
  Map<String, dynamic> toJson() => {
    'id': id,
    'text': text,
    'done': done,
    'order': order,
  };

  /// Creates a [TodoItem] from a JSON representation.
  factory TodoItem.fromJson(Map<String, dynamic> json) => TodoItem(
    id: json['id'],
    text: json['text'],
    done: json['done'] ?? false,
    order: json['order'],
  );
}
