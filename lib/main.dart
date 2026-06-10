import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

List<Map<String, String>> students = [];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Management App',
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final TextEditingController username = TextEditingController();
  final TextEditingController password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: username,
              decoration: const InputDecoration(
                labelText: "Username",
              ),
            ),
            TextField(
              controller: password,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Password",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text("Login"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const StudentPage(),
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}

class StudentPage extends StatefulWidget {
  const StudentPage({super.key});

  @override
  State<StudentPage> createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentPage> {
  final TextEditingController nameController =
  TextEditingController();

  final TextEditingController regController =
  TextEditingController();

  void addStudent() {
    setState(() {
      students.add({
        "name": nameController.text,
        "reg": regController.text,
      });
    });

    nameController.clear();
    regController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Registration"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration:
              const InputDecoration(labelText: "Student Name"),
            ),
            TextField(
              controller: regController,
              decoration:
              const InputDecoration(labelText: "Registration No"),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: addStudent,
              child: const Text("Save Student"),
            ),
            const SizedBox(height: 20),
            const Text(
              "Registered Students",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: students.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(students[index]["name"]!),
                      subtitle: Text(
                          students[index]["reg"]!),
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