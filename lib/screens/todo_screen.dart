import 'package:flutter/material.dart';
import '../models/todo_model.dart';
import '../services/api_service.dart';
import '../widgets/todo_dialog.dart';

class TodoScreen extends StatefulWidget {
  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final ApiService apiService = ApiService();
  List<Todo> todoList = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchTodos();
  }

  Future<void> fetchTodos() async {
    setState(() => isLoading = true);

    try {
      final data = await apiService.getTodos();
      setState(() {
        todoList = data;
      });
    } catch (e) {
      showMessage("Failed to load todos");
    }

    setState(() => isLoading = false);
  }

  void showMessage(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> addTodo(String title, String desc) async {
    try {
      await apiService.createTodo(title, desc);
      showMessage("Todo Added");
      fetchTodos();
    } catch (e) {
      showMessage("Add Failed");
    }
  }

  Future<void> updateTodo(
      String id, String title, String desc) async {
    try {
      await apiService.updateTodo(id, title, desc);
      showMessage("Todo Updated");
      fetchTodos();
    } catch (e) {
      showMessage("Update Failed");
    }
  }

  Future<void> deleteTodo(String id) async {
    try {
      await apiService.deleteTodo(id);
      showMessage("Todo Deleted");
      fetchTodos();
    } catch (e) {
      showMessage("Delete Failed");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("TODO App")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) =>
                TodoDialog(onSubmit: addTodo),
          );
        },
        child: Icon(Icons.add),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: todoList.length,
        itemBuilder: (context, index) {
          final todo = todoList[index];

          return Card(
            child: ListTile(
              title: Text(todo.title),
              subtitle: Text(todo.description),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => TodoDialog(
                    title: todo.title,
                    description: todo.description,
                    onSubmit: (title, desc) =>
                        updateTodo(
                            todo.id, title, desc),
                  ),
                );
              },
              trailing: IconButton(
                icon: Icon(Icons.delete,
                    color: Colors.red),
                onPressed: () =>
                    deleteTodo(todo.id),
              ),
            ),
          );
        },
      ),
    );
  }
}