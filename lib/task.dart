import 'package:flutter/material.dart';

class Task {
  String name;
  int minutes;
  String priority;
  String type;
  bool done;

  Task(this.name, this.minutes, this.priority, this.type, {this.done = false});
}


Color priorityColor(String p) {
  switch (p) {
    case 'High':
      return Colors.red;
    case 'Low':
      return Colors.green;
    default:
      return Colors.orange;
  }
}