import 'package:flutter/material.dart';
class mybutton extends StatelessWidget {
  final String text;
  VoidCallback onPressed;
  mybutton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(onPressed: onPressed,
    color: Colors.blue[50],
    child: Text(text),
    );
  }
}
