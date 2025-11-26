import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/task.dart';

class TaskForm extends StatefulWidget {
  final Task? task; // <-- AJOUT

  const TaskForm({super.key, this.task}); // <-- AJOUT

  @override
  State<TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<TaskForm> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();

    // Si une tâche est passée, remplir les champs
    if (widget.task != null) {
      titleController.text = widget.task!.title;
      descriptionController.text = widget.task!.description;
    }
  }

  void saveTask() async {
    if (widget.task == null) {
      // MODE AJOUT
      final task = Task(
        title: titleController.text,
        description: descriptionController.text,
      );
      await DatabaseHelper.instance.insertTask(task);
    } else {
      // MODE MODIFICATION
      final updatedTask = Task(
        id: widget.task!.id,
        title: titleController.text,
        description: descriptionController.text,
      );
      await DatabaseHelper.instance.updateTask(updatedTask);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.task == null ? "Nouvelle tâche" : "Modifier la tâche"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: titleController,
            decoration: const InputDecoration(labelText: "Titre"),
          ),
          TextField(
            controller: descriptionController,
            decoration: const InputDecoration(labelText: "Description"),
          ),
        ],
      ),
      actions: [
        TextButton(
          child: const Text("Annuler"),
          onPressed: () => Navigator.pop(context),
        ),
        ElevatedButton(
          onPressed: saveTask,
          child: Text(widget.task == null ? "Enregistrer" : "Modifier"),
        ),
      ],
    );
  }
}
