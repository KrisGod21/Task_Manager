import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'task_provider.dart';
import 'task.dart';
import 'task_form.dart';

class TaskListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("My Tasks"),
        centerTitle: true,
        elevation: 4,
      ),
      body: provider.tasks.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.inbox, size: 80, color: Colors.grey[400]),
                  SizedBox(height: 12),
                  Text("No tasks yet!",
                      style: TextStyle(fontSize: 18, color: Colors.grey[600])),
                  Text("Tap + to add your first task",
                      style: TextStyle(color: Colors.grey[500])),
                ],
              ),
            )
          : ListView.builder(
              itemCount: provider.tasks.length,
              itemBuilder: (context, index) {
                final task = provider.tasks[index];
                return Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 3,
                  margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    contentPadding: EdgeInsets.all(12),
                    title: Text(
                      task.title,
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    subtitle: Text(
                      "${task.status} • Due: ${task.dueDate.toLocal().toString().split('.')[0]}",
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                    trailing: Icon(Icons.chevron_right, color: Colors.deepPurple),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              TaskForm(editIndex: index, task: task),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => TaskForm()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
