import 'package:flutter/material.dart';

class detail_ht extends StatefulWidget {
  String hotel_name;

  detail_ht({super.key, required String this.hotel_name});

  
  @override
  State<detail_ht> createState() => _detail_htState();
}

class _detail_htState extends State<detail_ht> {
  get hotel_name => null;

  

  
  

  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: const Text("โรงแรม"),
        automaticallyImplyLeading: false,
       ),
       body: Column(
        children: [
            Text("$hotel_name"),

        ],
       ),
    );
  }
}