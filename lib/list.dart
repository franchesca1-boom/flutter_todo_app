// Import material design widgets (Scaffold, AppBar, Text, etc.)
import 'package:flutter/material.dart';
import 'theme_state.dart';
import 'auth_state.dart';
import 'login.dart';

// This page needs to UPDATE when tasks change
// So we use StatefulWidget
class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

// This class holds the STATE (data + logic)
class _TodoPageState extends State<TodoPage> {
  // Controller to read text typed by the user
  final TextEditingController _taskController = TextEditingController();

  // List that stores all tasks
  List<String> tasks = [];

  // FUNCTION: Add a new task
  void _addTask() {
    // Prevent adding empty tasks
    if (_taskController.text.trim().isEmpty) return;

    setState(() {
      // Add the task text to the list
      tasks.add(_taskController.text.trim());

      // Clear the input after adding
      _taskController.clear();
    });
  }

  // FUNCTION: Delete a task
  void _deleteTask(int index) {
    setState(() {
      // Remove the task at this index
      tasks.removeAt(index);
    });
  }

  // FUNCTION: Edit a task
  void _editTask(int index) {
    // Put the existing task text into input field
    _taskController.text = tasks[index];

    // Show dialog box
    showDialog(
      context: context,
      builder: (context) { 
        return AlertDialog(
          title: const Text("Edit Task"),

          // Input inside dialog
          content: TextField(
            controller: _taskController,
            autofocus: true,
            decoration: const InputDecoration(hintText: "Update your task"),
          ),

          // Buttons at bottom of dialog
          actions: [
            TextButton(
              onPressed: () {
                // Close dialog without saving
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

            TextButton(
              onPressed: () {
                setState(() {
                  // Update task text
                  tasks[index] = _taskController.text.trim();

                  // Clear input
                  _taskController.clear();
                });

                // Close dialog
                Navigator.pop(context);
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  // FUNCTION: Logout
  void _logout() {
    AuthState.isLoggedIn = false;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          _taskController.clear();

          await showDialog<void>(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: const Text('Add Task'),
                content: TextField(
                  controller: _taskController,
                  autofocus: true,
                  decoration: const InputDecoration(
                    hintText: 'Enter task description',
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () {
                      _addTask();
                      Navigator.of(context).pop();
                    },
                    child: const Text('Add'),
                  ),
                ],
              );
            },
          );
        },
        child: const Icon(Icons.add),
      ),

      appBar: AppBar(
        title: const Text("My Tasks"),
        centerTitle: true,
        backgroundColor:
            theme.appBarTheme.backgroundColor ?? theme.primaryColor,

        actions: [
          // 🔓 Logout button
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
            tooltip: 'Logout',
          ),

          // 🌙 Dark mode toggle button
          ValueListenableBuilder<bool>(
            valueListenable: ThemeState.isDarkMode,
            builder: (context, isDarkMode, _) {
              return IconButton(
                icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
                onPressed: ThemeState.toggleDarkMode,
              );
            },
          ),
        ],
      ),

      body: Column(
        children: [
          // ===== TASK LIST =====
          Expanded(
            child: tasks.isEmpty
                // If no tasks, show empty message
                ? Center(
                    child: Text(
                      "No tasks yet.\nAdd one!",
                      textAlign: TextAlign.center,
                      style: (theme.textTheme.titleMedium ?? const TextStyle())
                          .copyWith(
                            color:
                                theme.textTheme.bodySmall?.color ?? Colors.grey,
                            fontSize: 18,
                          ),
                    ),
                  )
                // If tasks exist, show list
                : ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        child: Dismissible(
                          key: ValueKey(tasks[index] + index.toString()),
                          direction: DismissDirection.horizontal,

                          // left->right = Edit, right->left = Delete
                          background: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            alignment: Alignment.centerLeft,
                            decoration: BoxDecoration(
                              color: Colors.indigo,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(Icons.edit, color: Colors.white),
                          ),
                          secondaryBackground: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            alignment: Alignment.centerRight,
                            decoration: BoxDecoration(
                              color: Colors.redAccent,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.delete,
                              color: Colors.white,
                            ),
                          ),

                          confirmDismiss: (direction) async {
                            if (direction == DismissDirection.startToEnd) {
                              // Edit flow
                              _editTask(index);
                              return false; // keep item, no removal
                            }

                            // Delete flow with confirmation
                            final shouldDelete = await showDialog<bool>(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('Delete task?'),
                                content: const Text(
                                  'Do you really want to delete this task?',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.of(context).pop(false),
                                    child: const Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.of(context).pop(true),
                                    child: const Text('Delete'),
                                  ),
                                ],
                              ),
                            );

                            return shouldDelete == true;
                          },

                          onDismissed: (direction) {
                            if (direction == DismissDirection.endToStart) {
                              _deleteTask(index);
                            }
                          },

                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: theme.cardColor,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: theme.shadowColor.withOpacity(0.05),
                                  blurRadius: 8,
                                ),
                              ],
                            ),
                            child: Text(
                              tasks[index],
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontSize: 16,
                              ),
                            ),
                          ),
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
