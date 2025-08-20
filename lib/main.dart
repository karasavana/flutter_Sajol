import 'package:flutter/material.dart';

void main() {
  dartFundamentals(); // optional, you can remove this in a GUI-only app
  runApp(MyApp());
}

void dartFundamentals() {
  int age = 20;
  double height = 152.5;
  String name = "Kara Savana Sajol";
  bool isStudent = true;

  List<String> favorites = ["banana", "apple", "grapes"];
  Map<String, int> rates = {"banana": 10, "apple": 10, "grapes": 10};

  for (int i = 1; i <= 5; i++) {
    print("\n""For Loop: $i");
  }

  int x = 1;
  while (x <= 5) {
    print("\" While Loop: $x");
    x++;
  }

  final school = "Mater Dei College";
  const pi = 3.1416;

  print("\n""Name: $name, Age: $age, Grade: $height, Is Student: $isStudent");
  print("Favorites: $favorites");
  print("Rates: $rates");
  print("School: $school, Pi: $pi");
}

// Part 3
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prelim App',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      debugShowCheckedModeBanner: false,
      home: PrelimApp(),
    );
  }
}

class PrelimApp extends StatefulWidget {
  @override
  _PrelimAppState createState() => _PrelimAppState();
}

class _PrelimAppState extends State<PrelimApp> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    SingleChildScrollView(
      padding: EdgeInsets.all(16.0),
      child: Align(
        alignment: Alignment.center,
        child: Text(
          "Steps for set up Flutter/Dart to create a new project:\n\n"
          "1. Search and download Flutter SDK\n"
          "2. Extract the Flutter folder and add it to your system PATH\n"
          "3. Open terminal and run: flutter doctor\n"
          "4. flutter create projectname\n"
          "5. cd projectname\n"
          "6. flutter run\n"
          "7. code .\n",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16),
        ),
      ),
    ),
    Center(
      child: Text(
        "Settings Page",
        style: TextStyle(fontSize: 18),
      ),
    ),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Prelim App"),
        backgroundColor: const Color.fromARGB(255, 91, 255, 121),
      ),
      body: Column(
        children: [
          Expanded(child: _pages[_selectedIndex]),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 20),
            child: Text(
              "Dart is a programming language, while Flutter is a UI toolkit or framework.",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color.fromARGB(255, 155, 88, 173),
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
