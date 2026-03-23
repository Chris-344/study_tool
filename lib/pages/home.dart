import 'package:flutter/material.dart';
import 'package:study_tool/util/add_note.dart';
import 'package:study_tool/util/note.dart';
import 'package:hive_flutter/hive_flutter.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late var box = Hive.box("Subjects");
  late List<String> subjects = List<String>.from(box.get("Subjects") ?? []);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AddNote();
            },
          ).then((_) {
            setState(() {
              subjects = List<String>.from(box.get("Subjects") ?? []);
            });
          });
        },
        child: Icon(Icons.add),
      ),
      appBar: AppBar(
        centerTitle: true,
        title: Text("Study Tool"),
        backgroundColor: Colors.amber,
      ),
      body: ListView.builder(
        itemCount: subjects.length,
        itemBuilder: (context, i) {
          return GestureDetector(
            onLongPress: () {
              setState(() {
                subjects.removeAt(i);
              });
              box.put("Subjects", subjects);
            },
            onTap: () {
              Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (BuildContext context) => Note(title: subjects[i]),
                ),
              );
            },
            child: Container(
              color: Colors.blue,
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.all(16),
              child: Text(
                subjects[i],
                style: const TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          );
        },
      ),
    );
  }
}
