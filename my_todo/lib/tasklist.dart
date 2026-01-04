import 'package:flutter/material.dart';
import 'package:my_todo/addtask.dart';
import 'task_model.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  List<Task> tasks = [];

  @override
  Widget build(BuildContext context) {
    final priorityTasks = tasks
        .where((t) => t.priority == Priority.high)
        .toList();

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 144, 192, 231),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔝 HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Welcome to Notes",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text("Have a great day"),
                    ],
                  ),
                  const CircleAvatar(
                    radius: 22,
                    backgroundImage: AssetImage('assets/images/myprofile.jpeg'),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ⭐ PRIORITY TASK
              const Text(
                "My Priority Task",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              // ⭐ PRIORITY SECTION WITH EMPTY STATE
              SizedBox(
                height: 130,
                child: priorityTasks.isEmpty
                    ? _emptyPriority()
                    : ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: priorityTasks.length,
                        itemBuilder: (context, index) {
                          final task = priorityTasks[index];
                          return _priorityCard(task);
                        },
                      ),
              ),

              const SizedBox(height: 20),

              // 📝 MY TASKS HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "My Tasks",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  FloatingActionButton(
                    mini: true,
                    backgroundColor: Colors.green,
                    child: const Icon(Icons.add),
                    onPressed: () async {
                      final newTask = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AddTaskScreen(),
                        ),
                      );
                      if (newTask != null) {
                        setState(() => tasks.add(newTask));
                      }
                    },
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // 📑 TABS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  Text(
                    "Today's Task",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text("Weekly Task"),
                  Text("Monthly Task"),
                ],
              ),

              const SizedBox(height: 10),

              // 📋 TASK LIST WITH EMPTY STATE
              Expanded(
                child: tasks.isEmpty
                    ? _emptyTasks()
                    : ListView.builder(
                        itemCount: tasks.length,
                        itemBuilder: (context, index) {
                          final task = tasks[index];
                          return _taskTile(task);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🟨 Priority Card
  Widget _priorityCard(Task task) {
    return Container(
      width: 180,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "${task.fromTime} - ${task.toTime}",
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
          const SizedBox(height: 8),
          Text(
            task.title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          Text(
            task.description,
            style: const TextStyle(fontSize: 14),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // 🧾 Normal Task Tile
  Widget _taskTile(Task task) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        // Title in bold
        title: Text(
          task.title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20, // optional: adjust size
          ),
        ),

        // Subtitle in normal text
        subtitle: Text(
          "${task.description}\n${task.fromTime} - ${task.toTime}\n",
          style: const TextStyle(fontWeight: FontWeight.normal, fontSize: 14),
        ),

        trailing: Text(
          task.priority.name.toUpperCase(),
          style: TextStyle(
            color: task.priority == Priority.high ? Colors.red : Colors.green,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // ❌ EMPTY PRIORITY
  Widget _emptyPriority() {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.3),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Text(
          "No priority tasks yet",
          style: TextStyle(fontSize: 14),
        ),
      ),
    );
  }

  // ❌ EMPTY TASK LIST
  Widget _emptyTasks() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.note_alt_outlined, size: 60, color: Colors.white70),
          SizedBox(height: 10),
          Text("No tasks added yet", style: TextStyle(fontSize: 16)),
          SizedBox(height: 6),
          Text("Tap + to add a new task", style: TextStyle(fontSize: 13)),
        ],
      ),
    );
  }
}
