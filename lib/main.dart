import 'package:flutter/material.dart';

void main() {
  runApp(const TaskFlowApp());
}

class Task {
  String title;
  bool isCompleted;

  Task(this.title, {this.isCompleted = false});
}

class TaskFlowApp extends StatelessWidget {
  const TaskFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TASKFLOW',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF151A30),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF65D6B3),
          secondary: Color(0xFFB9A5F8),
        ),
      ),
      home: const TaskHomePage(),
    );
  }
}

class TaskHomePage extends StatefulWidget {
  const TaskHomePage({super.key});

  @override
  State<TaskHomePage> createState() => _TaskHomePageState();
}

class _TaskHomePageState extends State<TaskHomePage> {
  final TextEditingController controller = TextEditingController();

  final List<Task> tasks = [
    Task('Complete project documentation'),
    Task('Practice Java programming'),
    Task('Learn Flutter development'),
  ];

  void addTask() {
    String title = controller.text.trim();

    if (title.isNotEmpty) {
      setState(() {
        tasks.add(Task(title));
        controller.clear();
      });
    }
  }

  void toggleTask(int index) {
    setState(() {
      tasks[index].isCompleted = !tasks[index].isCompleted;
    });
  }

  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  int get completedTasks =>
      tasks.where((task) => task.isCompleted).length;

  @override
  Widget build(BuildContext context) {
    double progress =
        tasks.isEmpty ? 0 : completedTasks / tasks.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TASKFLOW',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
            color: Color(0xFF65D6B3),
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF151A30),
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Manage your day.',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Small steps lead to big achievements.',
                style: TextStyle(color: Colors.white60),
              ),
              const SizedBox(height: 25),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF242B45),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'YOUR PROGRESS',
                      style: TextStyle(
                        color: Color(0xFFB9A5F8),
                        letterSpacing: 2,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '$completedTasks / ${tasks.length} completed',
                          style: const TextStyle(fontSize: 17),
                        ),
                        Text(
                          '${(progress * 100).round()}%',
                          style: const TextStyle(
                            color: Color(0xFF65D6B3),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: progress,
                      minHeight: 9,
                      backgroundColor: Colors.white12,
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(
                        Color(0xFF65D6B3),
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'My Tasks',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    '${tasks.length} Tasks',
                    style: const TextStyle(
                      color: Color(0xFFB9A5F8),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      onSubmitted: (_) => addTask(),
                      decoration: InputDecoration(
                        hintText: 'Enter a new task...',
                        filled: true,
                        fillColor: const Color(0xFF242B45),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    onPressed: addTask,
                    icon: const Icon(Icons.add),
                    style: IconButton.styleFrom(
                      backgroundColor: const Color(0xFF65D6B3),
                      foregroundColor: const Color(0xFF151A30),
                      padding: const EdgeInsets.all(16),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Expanded(
                child: tasks.isEmpty
                    ? const Center(
                        child: Text(
                          'No tasks yet. Add your first task!',
                          style: TextStyle(color: Colors.white60),
                        ),
                      )
                    : ListView.builder(
                        itemCount: tasks.length,
                        itemBuilder: (context, index) {
                          final task = tasks[index];

                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(
                              color: const Color(0xFF242B45),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: ListTile(
                              leading: Checkbox(
                                value: task.isCompleted,
                                activeColor:
                                    const Color(0xFF65D6B3),
                                onChanged: (_) => toggleTask(index),
                              ),
                              title: Text(
                                task.title,
                                style: TextStyle(
                                  decoration: task.isCompleted
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                  color: task.isCompleted
                                      ? Colors.white38
                                      : Colors.white,
                                ),
                              ),
                              trailing: IconButton(
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Color(0xFFFF9671),
                                ),
                                onPressed: () => deleteTask(index),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}