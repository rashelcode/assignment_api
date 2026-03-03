import 'package:flutter/material.dart';

class TodoDialog extends StatefulWidget {
  final Function(String, String) onSubmit;
  final String? title;
  final String? description;

  const TodoDialog({
    Key? key,
    required this.onSubmit,
    this.title,
    this.description,
  }) : super(key: key);

  @override
  State<TodoDialog> createState() => _TodoDialogState();
}

class _TodoDialogState extends State<TodoDialog> {
  late TextEditingController titleController;
  late TextEditingController descController;

  @override
  void initState() {
    super.initState();
    titleController =
        TextEditingController(text: widget.title ?? "");
    descController =
        TextEditingController(text: widget.description ?? "");
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Todo"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: titleController,
            decoration: InputDecoration(labelText: "Title"),
          ),
          TextField(
            controller: descController,
            decoration: InputDecoration(labelText: "Description"),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: () {
            if (titleController.text.isNotEmpty) {
              widget.onSubmit(
                titleController.text,
                descController.text,
              );
              Navigator.pop(context);
            }
          },
          child: Text("Save"),
        ),
      ],
    );
  }
}