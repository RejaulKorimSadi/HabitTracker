import 'package:flutter/material.dart';

void main() {
  runApp(HabitApp()); // Entry point of the app, calling the root widget
}

// Root widget of the app
class HabitApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daily Habits Tracker', // App title
      home: HabitTracker(), // Sets the home screen
      debugShowCheckedModeBanner: false,
    );
  }
}

// Stateful widget to manage the list and states
class HabitTracker extends StatefulWidget {
  @override
  _HabitTrackerState createState() => _HabitTrackerState();
}

// State class
class _HabitTrackerState extends State<HabitTracker> {
  // List to store habits
  List<Map<String, dynamic>> habits = [];

  // Controller to read input from TextField
  TextEditingController habitController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold( // Main layout widget
      appBar: AppBar(
        title: Text('Habit Tracker'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Adds padding around the content
        child: Column(
          children: [
            // TextField to type new habit
            TextField(
              controller: habitController,
              decoration: InputDecoration(
                labelText: 'Enter a new habit',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10), // Adds space between elements

            // Button to add the habit to the list
            ElevatedButton(
              onPressed: () {
                if (habitController.text.isNotEmpty) {
                  setState(() {
                    habits.add({
                      'title': habitController.text,
                      'done': false,
                    });
                    habitController.clear(); // Clear after adding
                  });
                }
              },
              child: Text('Add Habit'),
            ),
            SizedBox(height: 20),

            // Expanded: allows ListView to take available space
            Expanded(
              child: ListView.builder(
                itemCount: habits.length,
                itemBuilder: (context, index) {
                  return CheckboxListTile(
                    title: Text(habits[index]['title']),
                    value: habits[index]['done'],
                    onChanged: (bool? value) {
                      setState(() {
                        habits[index]['done'] = value!;
                      });
                    },
                    secondary: IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          habits.removeAt(index);
                        });
                      },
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
