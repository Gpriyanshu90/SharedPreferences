import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController nameController = TextEditingController();
  String savedValue = "No Value Saved";

  @override
  void initState() {
    super.initState();
    getValue();
  }

  Future<void> saveValue() async {
    var prefs = await SharedPreferences.getInstance();
    prefs.setString("name", nameController.text.toString());
    getValue();
  }

  Future<void> getValue() async {
    var prefs = await SharedPreferences.getInstance();
    var value = prefs.getString("name");

    setState(() {
      savedValue = value != null ? value : "No Value Saved";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // 👈 background same
      appBar: AppBar(
        backgroundColor: Colors.blue, // 👈 AppBar blue
        title: const Text(
          "Shared Pref",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: SizedBox(
          width: 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  label: const Text(
                    "Name",
                    style: TextStyle(color: Colors.blue),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(21),
                    borderSide: const BorderSide(
                      color: Colors.blue, // 👈 blue border
                      width: 2,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(21),
                    borderSide: const BorderSide(
                      color: Colors.blue,
                      width: 2,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 11),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue, // 👈 blue button
                  foregroundColor: Colors.white,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                ),
                onPressed: saveValue,
                child: const Text("Save"),
              ),

              const SizedBox(height: 11),

              const Text(
                "Saved Value",
                style: TextStyle(color: Colors.black54),
              ),

              const SizedBox(height: 5),

              Text(
                savedValue,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
