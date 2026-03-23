import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class Note extends StatefulWidget {
  final String title;
  const Note({super.key, required this.title});

  @override
  State<Note> createState() => _NoteState();
}

class _NoteState extends State<Note> {
  final TextEditingController _contents = TextEditingController();
  late FocusNode myFocusNode;

  late var box = Hive.box(widget.title);

  @override
  void initState() {
    super.initState();
    myFocusNode = FocusNode();
  }

  void saveText() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
        actions: [TextButton(onPressed: saveText, child: Text("Save"))],
      ),
      body: GestureDetector(
        onTap: () {
          myFocusNode.requestFocus();
        },

        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              controller: _contents,
              maxLines: null,
              keyboardType: TextInputType.multiline,
              focusNode: myFocusNode,
              decoration: null,
            ),
          ),
        ),
      ),
    );
  }
}
