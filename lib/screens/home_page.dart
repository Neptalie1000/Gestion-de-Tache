import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/task.dart';
import '../widgets/task_form.dart';
class HomePage extends StatefulWidget {
const HomePage({super.key});
@override
State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
late Future<List<Task>> taskList;
@override
void initState() {
super.initState();
refreshTasks();
}
void refreshTasks() {
setState(() {
taskList = DatabaseHelper.instance.getTasks();
});
}
void deleteTask(int id) async {
await DatabaseHelper.instance.deleteTask(id);
refreshTasks();
}
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text("Liste des tâches")),
floatingActionButton: FloatingActionButton(
onPressed: () {
showDialog(
context: context,
builder: (_) => const TaskForm(),
).then((_) => refreshTasks());
},
child: const Icon(Icons.add),
),
body: FutureBuilder<List<Task>>(
future: taskList,
builder: (context, snapshot) {
if (!snapshot.hasData) {
return const Center(child: CircularProgressIndicator());
}
final tasks = snapshot.data!;
if (tasks.isEmpty) {
return const Center(child: Text("Aucune tâche enregistrée"));
}
return ListView.builder(
itemCount: tasks.length,
itemBuilder: (_, index) {
final t = tasks[index];
return ListTile(
title: Text(t.title),
subtitle: Text(t.description),
trailing: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    IconButton(
      icon: const Icon(Icons.edit, color: Colors.blue),
      onPressed: () {
        showDialog(
          context: context,
          builder: (_) => TaskForm(task: t), // <-- Passer la tâche
        ).then((_) => refreshTasks());
      },
    ),
    IconButton(
      icon: const Icon(Icons.delete, color: Colors.red),
      onPressed: () => deleteTask(t.id!),
    ),
  ],
),

);
},
);
},
),
);
}
}