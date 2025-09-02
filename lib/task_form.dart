import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'task_provider.dart';
import 'task.dart';
import 'notification_service.dart';


class TaskForm extends StatefulWidget {
  final int? editIndex;
  final Task? task;

  const TaskForm({super.key, this.editIndex, this.task});

  @override
  _TaskFormState createState() => _TaskFormState();
}

class _TaskFormState extends State<TaskForm> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  DateTime? _dueDate;
  String _status = "Pending";

  @override
  void initState() {
    super.initState();
    if (widget.task != null) {
      _titleController.text = widget.task!.title;
      _descController.text = widget.task!.description;
      _dueDate = widget.task!.dueDate;
      _status = widget.task!.status;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: Text(widget.task == null ? "Add Task" : "Edit Task")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(labelText: "Title"),
            ),
            TextField(
              controller: _descController,
              decoration: InputDecoration(labelText: "Description"),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text(_dueDate == null
                    ? "Pick Due Date"
                    : _dueDate!.toLocal().toString().split(' ')[0]),
                Spacer(),
                ElevatedButton(
                  onPressed: () async {
                    DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      setState(() => _dueDate = picked);
                    }
                  },
                  child: Text("Select Date"),
                ),
              ],
            ),
            DropdownButton<String>(
              value: _status,
              items: ["Pending", "In Progress", "Completed"]
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (val) => setState(() => _status = val!),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Save"),
              onPressed: () {
                if (_titleController.text.isEmpty || _dueDate == null) return;
                final task = Task(
                  title: _titleController.text,
                  description: _descController.text,
                  dueDate: _dueDate!,
                  status: _status,
                );
                if (widget.task == null) {
  provider.addTask(task);
} else {
  provider.updateTask(widget.editIndex!, task);
}

// Schedule notification at due date
NotificationService.scheduleNotification(
  DateTime.now().millisecondsSinceEpoch ~/ 1000, // unique ID
  "Task Reminder: ${task.title}",
  task.description,
  task.dueDate,
);
NotificationService.showNow(
  DateTime.now().millisecondsSinceEpoch ~/ 1000,
  "Task Saved: ${task.title}",
  task.description,
);

                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
