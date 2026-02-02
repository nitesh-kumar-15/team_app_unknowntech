import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // TASK 1: Change the title of the app
      title: 'Flutter Team Sprint',
      theme: ThemeData(
        // TASK 2: Change the primary swatch color
        primarySwatch: Colors.indigo,
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // TASK 3: Change the text in the top bar
        title: Text('DevTeam Collaboration'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // --- ROUND 1 FEATURE: PROFILE CARD ---
            // This satisfies the feature requirement for the first round.
            Card(
              elevation: 4,
              margin: EdgeInsets.all(16),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.person, size: 50, color: Colors.indigo),
                    SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Lead Developer', 
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text('Major: Computer Science', 
                          style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            SizedBox(height: 20),

            // TASK 4: Change the main text below
            Text(
              'Team Synergy App',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            // TASK 5: Change the subtitle text
            Text(
              'Building features through Git collaboration.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                print('Feature Sprint Active!');
              },
              // TASK 6: Change the text on the button
              child: Text('View Team Progress'),
              // TASK 8: Add custom styling to the ElevatedButton
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
              ),
            ),

            SizedBox(height: 20),

            // TASK 7: Add a new Text widget below
            Text(
              'Created by: Nitesh',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}