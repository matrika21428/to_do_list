import 'package:flutter/material.dart';
import 'package:to_do_list/button.dart';
import 'package:to_do_list/database.dart';
import 'package:to_do_list/todo_tile.dart';
import 'package:hive_flutter/hive_flutter.dart';

class TodoPage extends StatefulWidget {
  TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  void onsave() {
    setState(() {
      db.toDoList.add([_controller.text, false]);
      _controller.clear();
    });
    Navigator.of(context).pop();
    db.updateDatabase();// close the dialog
  }

  void oncancel() {
    _controller.clear();
    Navigator.of(context).pop();
  }

  ToDoDatabase db = ToDoDatabase();

  final _mybox = Hive.box('mybox');

  void initState() {
    if (_mybox.get("To Do List") == null) {
      db.createInitialData();
    }
    else{
        db.loadData();
    }

    super.initState();
  }

  final _controller = TextEditingController();

  void checkBoxChanged(bool? value, int index) {
    setState(() {
      db.toDoList[index][1] = !db.toDoList[index][1];
    });
    db.updateDatabase();
  }

  void new_task() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Container(
            height: 120,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.blue[50],
                    hintText: "Add a new task",
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    mybutton(text: "Save", onPressed: onsave),
                    mybutton(text: "Cancel", onPressed: oncancel),
                  ],
                ),
              ],
            ),
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
          backgroundColor: Colors.blue[400],
        );
      },
    );
  }

  void deletetask(int index) {
    setState(() {
      db.toDoList.removeAt(index);
    });
    db.updateDatabase();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[200],
      appBar: AppBar(
        backgroundColor: Colors.blue[400],
        toolbarHeight: 80,
        centerTitle: true,
        title: Text(
          "TO DO LIST",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: new_task,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(27)),
        backgroundColor: Colors.blue[400],
        child: Icon(Icons.add, size: 40, color: Colors.white),
      ),
      body: ListView.builder(
        itemCount: db.toDoList.length,
        itemBuilder: (context, index) {
          return todo_tile(
            task_name: db.toDoList[index][0],
            task_completed: db.toDoList[index][1],
            onChanged: (value) => checkBoxChanged(value, index),
            delete: () => deletetask(index),
          );
        },
      ),
    );
  }
}
