import 'package:hive_flutter/hive_flutter.dart';

class ToDoDatabase {
  List toDoList = [];

  final _mybox = Hive.box('mybox');

  // Create initial data if the list is empty or doesn't exist
  void createInitialData() {
    toDoList = [
      ["This is an example", false]
    ];
  }

  // Load data from the Hive box
  void loadData() {
    // Load the data if it exists, otherwise create initial data
    if (_mybox.get('To Do List') == null) {
      createInitialData();
      updateDatabase(); // Update the box with initial data if not already present
    } else {
      toDoList = _mybox.get('To Do List');
    }
  }

  // Update data in the Hive box
  void updateDatabase() {
    _mybox.put('To Do List', toDoList);
  }
}
