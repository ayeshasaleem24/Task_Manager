import 'package:flutter/material.dart';
import 'package:my_todo/tasklist.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Manage Your Daily To-Do',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: FirstScreen(),
    );
  }
}

class FirstScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Manage Your Daily To-Do',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 30,
            ), // Make the title bold
          ),
        ),
        backgroundColor:
            Colors.blue[50], // Keep the AppBar background color default
      ),
      body: Container(
        color: Colors.blue[50], // Light blue background for the app's body
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Central Image
              Image.asset('assets/images/mytask.png', width: 350, height: 350),
              SizedBox(height: 20),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 80,
                      height: 10,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(
                          5,
                        ), // Apply rounded corners
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      width: 80,
                      height: 10,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 179, 237, 245),
                        borderRadius: BorderRadius.circular(
                          5,
                        ), // Apply rounded corners
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      width: 80,
                      height: 10,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 179, 237, 245),
                        borderRadius: BorderRadius.circular(
                          5,
                        ), // Apply rounded corners
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              // Message
              Text(
                'Without much worry, just manage things as easy as a piece of cake.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black, // text color
                ),
              ),
              SizedBox(height: 40),
              // Create a Note Button
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NotesScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.black,
                ),
                child: const Text('Create a Note'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
