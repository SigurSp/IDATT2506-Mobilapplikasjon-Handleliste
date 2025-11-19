import 'package:flutter/material.dart';

import '../data/storage_service.dart';
import '../models/todo_item.dart';
import '../models/todo_list.dart';
import '../widgets/todo_item_tile.dart';

/// The main screen of the app displaying to-do lists and their items
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

/// State class for HomeScreen
class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  List<TodoList> lists = [];
  late TabController _tabController;
  final _textController = TextEditingController();
  final _focusNode = FocusNode();
  final _storage = StorageService();

  /// Initializes the state and loads data
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  /// Loads all to-do lists from storage
  Future<void> _loadData() async {
    final loadedLists = await _storage.loadAllLists();
    setState(() {
      lists = loadedLists;
      _tabController = TabController(length: lists.length, vsync: this);
    });
  }

  /// Adds a new to-do list
  void _addList() async {
    final controller = TextEditingController();

    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Ny liste'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Navn'),
          onSubmitted: (_) => Navigator.pop(ctx, controller.text.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Avbryt'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: const Text('OK'),
          ),
        ],
      ),
    );

    if (name != null && name.isNotEmpty) {
      final newList = TodoList(name: name);
      setState(() {
        lists.add(newList);
        lists.sort((a, b) => a.name.compareTo(b.name));
        _tabController = TabController(length: lists.length, vsync: this)
          ..animateTo(lists.indexOf(newList));
      });
      await _storage.saveList(newList);
    }
  }

  /// Deletes a to-do list at the specified index
  void _deleteList(int index) async {
    final list = lists[index];
    await _storage.deleteList(list.id);
    setState(() {
      lists.removeAt(index);
      _tabController = TabController(length: lists.length, vsync: this);
    });
  }

  /// Adds a new item to the current to-do list
  void _addItem(String text) {
    if (text.trim().isEmpty) return;
    final list = lists[_tabController.index];
    final newItem = TodoItem(text: text.trim(), order: list.items.length);
    setState(() => list.items.add(newItem));
    _storage.saveList(list);
    _textController.clear();
    _focusNode.requestFocus();
  }

  /// Toggles the done status of a to-do item
  void _toggleDone(TodoList list, TodoItem item) {
    setState(() {
      final idx = list.items.indexOf(item);
      list.items[idx] = item.copyWith(done: !item.done);
      list.items.sort((a, b) {
        if (a.done && !b.done) return 1;
        if (!a.done && b.done) return -1;
        return a.order.compareTo(b.order);
      });
      for (int i = 0; i < list.items.length; i++) {
        list.items[i] = list.items[i].copyWith(order: i);
      }
    });
    _storage.saveList(list);
  }

  /// Reorders items in the to-do list
  void _reorderItems(TodoList list, int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex--;
      final item = list.items.removeAt(oldIndex);
      list.items.insert(newIndex, item);
      for (int i = 0; i < list.items.length; i++) {
        list.items[i] = list.items[i].copyWith(order: i);
      }
    });
    _storage.saveList(list);
  }

  /// Builds the widget tree for the HomeScreen
  @override
  Widget build(BuildContext context) {
    if (lists.isEmpty) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text('Handlelister'),
        actions: [
          IconButton(icon: const Icon(Icons.add), onPressed: _addList),
          PopupMenuButton<int>(
            onSelected: _deleteList,
            itemBuilder: (_) => lists
                .asMap()
                .entries
                .map(
                  (e) => PopupMenuItem(
                    value: e.key,
                    child: Text('Slett ${e.value.name}'),
                  ),
                )
                .toList(),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: lists.map((l) => Tab(text: l.name)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: lists.map((list) {
          final undone = list.items.where((i) => !i.done).toList();
          final done = list.items.where((i) => i.done).toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: TextField(
                  controller: _textController,
                  focusNode: _focusNode,
                  decoration: const InputDecoration(
                    hintText: 'Ny vare...',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: _addItem,
                ),
              ),
              Expanded(
                child: ReorderableListView(
                  onReorder: (oldIdx, newIdx) =>
                      _reorderItems(list, oldIdx, newIdx),
                  proxyDecorator: (child, _, __) => Material(
                    elevation: 8,
                    borderRadius: BorderRadius.circular(8),
                    child: child,
                  ),
                  children: [
                    for (final item in undone)
                      ReorderableDragStartListener(
                        key: ValueKey(item.id),
                        index: list.items.indexOf(item),
                        child: TodoItemTile(
                          item: item,
                          onTap: () => _toggleDone(list, item),
                        ),
                      ),
                    for (final item in done)
                      ReorderableDragStartListener(
                        key: ValueKey(item.id),
                        index: list.items.indexOf(item),
                        child: TodoItemTile(
                          item: item,
                          onTap: () => _toggleDone(list, item),
                          trailing: const Icon(
                            Icons.check,
                            color: Colors.green,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  /// Disposes controllers and focus nodes
  @override
  void dispose() {
    _tabController.dispose();
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }
}
