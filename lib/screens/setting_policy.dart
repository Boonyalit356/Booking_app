import 'package:flutter/material.dart';

class set_policy extends StatelessWidget {
  const set_policy({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      height: 200,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey),
      ),
      child: SingleChildScrollView(
        child: Text(
          "คำอธิบายต่างๆ                                                                       .",
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
