import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class todo_tile extends StatefulWidget {
  final String task_name;
  final bool task_completed;
  final Function(bool?)? onChanged;
  final VoidCallback delete;

  todo_tile({
    super.key,
    required this.task_name,
    required this.task_completed,
    required this.onChanged,
    required this.delete,
  });

  @override
  State<todo_tile> createState() => _todo_tileState();
}

class _todo_tileState extends State<todo_tile> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 25, right: 25, top: 25),
      child: Slidable(
        endActionPane: ActionPane(
          motion: StretchMotion(),
          children: [
            SlidableAction(
              onPressed: (context) => widget.delete(),

              icon: Icons.delete,

              backgroundColor: Colors.red,
            ),
          ],
        ),
        child: Container(
          padding: EdgeInsets.all(15),
          child: Row(
            children: [
              Checkbox(
                value: widget.task_completed,
                onChanged: widget.onChanged,
                activeColor: Colors.black,
              ),
              Text(
                widget.task_name,
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Roboto',
                  fontSize: 24,
                  decoration:
                      widget.task_completed
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                  decorationColor: Colors.black,
                  decorationThickness: 2,
                ),
              ),
            ],
          ),
          decoration: BoxDecoration(
            color: Colors.blue[300],
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
