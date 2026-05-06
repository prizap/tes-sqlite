import 'package:flutter/material.dart';
import 'package:tes_sqlite/database/dbhelper.dart';
import 'package:tes_sqlite/models/todo_model.dart';

class Todo_Page extends StatefulWidget {
  const Todo_Page({super.key});

  @override
  State<Todo_Page> createState() => _Todo_PageState();
}

class _Todo_PageState extends State<Todo_Page> {
  final DatabaseHelper _db = DatabaseHelper.instance;
  List<Todo> _todos = [];
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadTodos(); // Muat data saat halaman dibuka
  }

  Future<void> _loadTodos() async {
    final data = await _db.getAllTodos();
    setState(() => _todos = data);
  }

  Future<void> _addTodo() async {
    if (_controller.text.isEmpty) return;
    await _db.insertTodo(Todo(title: _controller.text));
    _controller.clear();
    _loadTodos();
  }

  Future<void> _toggleDone(Todo todo) async {
    await _db.updateTodo(
      Todo(id: todo.id, title: todo.title, isDone: !todo.isDone),
    );
    _loadTodos();
  }

  Future<void> _delete(int id) async {
    await _db.deleteTodo(id);
    _loadTodos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('To-Do SQLite')),
      body: Column(
        children: [
          // Input field + tombol tambah
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Tambah tugas baru...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addTodo,
                  child: const Text('Tambah'),
                ),
              ],
            ),
          ),

          // Daftar to-do dari database
          Expanded(
            child: ListView.builder(
              itemCount: _todos.length,
              itemBuilder: (ctx, i) {
                final todo = _todos[i];
                return ListTile(
                  leading: Checkbox(
                    value: todo.isDone,
                    onChanged: (_) => _toggleDone(todo),
                  ),
                  title: Text(
                    todo.title,
                    style: TextStyle(
                      decoration: todo.isDone
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _delete(todo.id!),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
