import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portfolio App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const HomePage(),
    );
  }
}

// ---------------- HOME PAGE ----------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Portfolio")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              child: Icon(Icons.person, size: 50),
            ),
            const SizedBox(height: 16),
            const Text("Krishna Charitha",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Text("Aspiring Software Developer",
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),

            ElevatedButton(
              child: const Text("About Me"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutPage()),
                );
              },
            ),
            ElevatedButton(
              child: const Text("Skills"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SkillsPage()),
                );
              },
            ),
            ElevatedButton(
              child: const Text("Projects"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProjectsPage()),
                );
              },
            ),
            ElevatedButton(
              child: const Text("Contact"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ContactPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- ABOUT PAGE ----------------
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("About Me")),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          "I am a passionate student who enjoys learning Flutter, Python, and Java. "
              "I love solving problems and building apps with modern technologies.",
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}

// ---------------- SKILLS PAGE ----------------
class SkillsPage extends StatelessWidget {
  const SkillsPage({super.key});

  final List<String> skills = const [
    "Flutter",
    "Dart",
    "Java",
    "Python",
    "SQL",
    "Firebase",
    "Machine Learning"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Skills")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 10,
          children: skills.map((s) => Chip(label: Text(s))).toList(),
        ),
      ),
    );
  }
}

// ---------------- PROJECTS PAGE ----------------
class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  final List<Map<String, String>> projects = const [
    {
      "title": "Waste Management System",
      "desc": "SQL-based system for tracking waste collection and recycling."
    },
    {
      "title": "E-commerce App",
      "desc": "Mobile app for shopping with cart and payment integration."
    },
    {
      "title": "Portfolio Website",
      "desc": "Personal website showcasing skills and projects."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Projects")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: projects
            .map((p) => Card(
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            leading: const Icon(Icons.work, color: Colors.indigo),
            title: Text(p["title"]!,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(p["desc"]!),
          ),
        ))
            .toList(),
      ),
    );
  }
}

// ---------------- CONTACT PAGE ----------------
class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  static const String email = "kcharitha1216@gmail.com";
  static const String phone = "8019138973";
  static const String location = "Telangana, India";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contact")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            ListTile(
              leading: Icon(Icons.email, color: Colors.indigo),
              title: Text("Email"),
              subtitle: Text(email),
            ),
            ListTile(
              leading: Icon(Icons.phone, color: Colors.indigo),
              title: Text("Phone"),
              subtitle: Text(phone),
            ),
            ListTile(
              leading: Icon(Icons.location_on, color: Colors.indigo),
              title: Text("Location"),
              subtitle: Text(location),
            ),
          ],
        ),
      ),
    );
  }
}
