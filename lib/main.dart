import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  @override
  State<MainApp> createState() => MainAppState();
}

class MainAppState extends State<MainApp> {
  final GlobalKey<ScaffoldMessengerState> MessengerKey = GlobalKey<ScaffoldMessengerState>();
  List<String> taskList = [];
  TextEditingController textController = TextEditingController(); // intermidiate tool to manage text field datas
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      scaffoldMessengerKey: MessengerKey,
      home: Scaffold(
        backgroundColor: const Color(0xFFFAFAFA),
        appBar: AppBar(
          centerTitle: false,
          title: Text(
            "To-do List App",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          backgroundColor: const Color(0xFF3F51B5),
        ),
        body: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(10),
                    child: TextField(
                      controller: textController,
                      decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.indigo),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.amber,
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        label: Text("Enter a To-Do"),
                      ),
                    ),
                  ),
                ),
                MaterialButton(
                  color: Colors.amber,
                  height: 50,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  onPressed: () {
                    if (textController.text.trim().isEmpty) {
                      MessengerKey.currentState!.showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Task cannot be Empty!', style: TextStyle(fontWeight: FontWeight.bold)),
                          behavior: SnackBarBehavior.floating, // looks nicer
                          backgroundColor: Color.fromARGB(230, 255, 0, 0),
                          duration: Duration(seconds: 1),
                        ),
                      );
                      return;
                    }
                    setState(() {
                      taskList.add(textController.text.trim());
                      textController.clear();
                    });
                  },
                  child: Text(
                    "Add",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            Flexible(
              child: ListView.builder(
                itemCount: taskList.length,
                itemBuilder: (context, index) {
                  return Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          child: Text(
                            taskList[index],
                            style: TextStyle(fontSize: 20),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.edit),
                        color: Colors.blueAccent,
                        tooltip: "Edit Task",
                        onPressed: () => _editTask(context, index),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        color: Color(0xFFFF0000),
                        tooltip: "Delete",
                        onPressed: () =>
                            setState(() => taskList.removeAt(index)),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
  void _editTask(BuildContext ctx, int index) async {
  final original = taskList[index];
  final controller = TextEditingController(text: original);

  final updated = await showDialog<String>(
    context: ctx,
    builder: (_) => AlertDialog(
      title: const Text('Edit task'),
      content: TextField(
        controller: controller,
        autofocus: true,
        decoration: const InputDecoration(
          hintText: 'Enter new task name',
        ),
      ),
      actions: [
        TextButton(
          child: const Text('CANCEL'),
          onPressed: () => Navigator.pop(ctx),          // returns null
        ),
        ElevatedButton(
          child: const Text('SAVE'),
          onPressed: () {
            final txt = controller.text.trim();
            if (txt.isNotEmpty) Navigator.pop(ctx, txt); // returns new text
          },
        ),
      ],
    ),
  );

  if (updated != null && updated != original) {
    setState(() => taskList[index] = updated);
    MessengerKey.currentState!.showSnackBar(
      const SnackBar(
        content: Text('Task updated'),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 1),
      ),
    );
  }
}
}
