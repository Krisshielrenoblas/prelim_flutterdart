import 'package:flutter/material.dart';

void main() {
  dartFundamentals();
  runApp(MyApp());
}
//dart fundamental
void dartFundamentals() {
  int age = 18;
  double grade = 1.5;
  String name = "Krisshiel";
  bool isStudent = true;

  //list and map
  List<String> subjects = ["Networking", "CC302", "GEELEC"];
  Map<String, double> scores = {"Networking": 1.8, "CC302": 2.0, "GEELEC": 1.5};

  // for loop
  for (int i = 1; i <= 5; i++) {
    print("For Loop: $i");
  }

  //while loop
  int i = 1;
  while (i <= 5) {
    print("While Loop: $i");
    i++;
  }

  //final and const
  final school = "Mater Dei College";
  const pi = 1.2345;

  print("Name: $name, Age: $age, Grade: $grade, Is Student: $isStudent");
  print("Subjects: $subjects");
  print("Scores: $scores");
  print("School: $school, Pi: $pi");
}
//Main app widget
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prelim App',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
//home page
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Prelim App"),
        backgroundColor: Colors.pink[70],
      ),
      backgroundColor: Colors.pink[80],
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Steps to Set Up Flutter & Dart:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10),
              Text(
                '''1. Install Flutter SDK\n2. Install Dart SDK\n
                3. Use VS Code or Android Studio\n4. Run flutter doctor\n5. Create project: flutter create project_name\n6. Open folder\n7. Run: flutter run''',
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              Text(
                "Flutter is the framework.\nDart is the programming language.",
                style: TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),

      //buttom navigation
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.pink[50],
        selectedItemColor: Colors.pink[200],
        unselectedItemColor: Colors.pink[200],
        currentIndex: 0, 
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}