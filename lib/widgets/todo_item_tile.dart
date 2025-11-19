import 'package:flutter/material.dart';

import '../models/todo_item.dart';

/// A widget that displays a to-do item as a ListTile
class TodoItemTile extends StatelessWidget {
  final TodoItem item;
  final VoidCallback onTap;
  final Widget? trailing;

  const TodoItemTile({
    super.key,
    required this.item,
    required this.onTap,
    this.trailing,
  });

  /// Builds the widget tree for the TodoItemTile
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        item.text,
        style: TextStyle(
          decoration: item.done ? TextDecoration.lineThrough : null,
          color: item.done ? Colors.grey : null,
        ),
      ),
      trailing: trailing,
      onTap: onTap,
      onLongPress: () => ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Dra for å flytte'))),
    );
  }
}
