import 'package:flutter/material.dart';
import 'task_model.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final fromTimeCtrl = TextEditingController();
  final toTimeCtrl = TextEditingController();

  Priority selectedPriority = Priority.low;

  InputDecoration _boxDecoration(String hint) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white,
      hintText: hint,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 144, 192, 231),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 144, 192, 231),
        elevation: 0,
        title: const Text(
          "Create New Task",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ⏰ FROM - TO
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("From"),
                      const SizedBox(height: 6),
                      TextField(
                        controller: fromTimeCtrl,
                        decoration: _boxDecoration("10:00 A.M"),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("To"),
                      const SizedBox(height: 6),
                      TextField(
                        controller: toTimeCtrl,
                        decoration: _boxDecoration("04:30 P.M"),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 📝 TITLE
            const Text("Title"),
            const SizedBox(height: 6),
            TextField(controller: titleCtrl, decoration: _boxDecoration("")),

            const SizedBox(height: 16),

            // 📄 DESCRIPTION
            const Text("Description"),
            const SizedBox(height: 6),
            TextField(
              controller: descCtrl,
              maxLines: 4,
              decoration: _boxDecoration(""),
            ),

            const SizedBox(height: 20),

            // ⭐ PRIORITY
            const Text("Choose Priority"),
            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: Priority.values.map((p) {
                Color color;
                if (p == Priority.high) {
                  color = Colors.red;
                } else if (p == Priority.medium) {
                  color = Colors.orange;
                } else {
                  color = Colors.green;
                }

                return ChoiceChip(
                  label: Text(p.name),
                  selected: selectedPriority == p,
                  selectedColor: color.withOpacity(0.8),
                  onSelected: (_) => setState(() => selectedPriority = p),
                );
              }).toList(),
            ),

            const Spacer(),

            // ➕ ADD BUTTON
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 45, 122, 153),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("Add"),
                onPressed: () {
                  Navigator.pop(
                    context,
                    Task(
                      title: titleCtrl.text,
                      description: descCtrl.text,
                      fromTime: fromTimeCtrl.text,
                      toTime: toTimeCtrl.text,
                      priority: selectedPriority,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
