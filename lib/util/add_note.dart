import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class AddNote extends StatefulWidget {
  const AddNote({super.key});

  @override
  State<AddNote> createState() => _AddNoteState();
}

class _AddNoteState extends State<AddNote> {
  final TextEditingController _titlename = TextEditingController();

  late var box = Hive.box("Subjects");
  late List<String> subjects = List<String>.from(box.get("Subjects") ?? []);

  void add() {
    setState(() {
      subjects.add(_titlename.text);
    });
    box.put("Subjects", subjects);
    _titlename.clear();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Add Note"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _titlename,
            decoration: InputDecoration(
              label: Text("Note Name"),
              border: OutlineInputBorder(),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Cancel"),
              ),
              TextButton(onPressed: add, child: Text("Submit")),
            ],
          ),
        ],
      ),
    );
  }
}
