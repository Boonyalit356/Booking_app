import 'package:flutter/material.dart';

class set_question_scn extends StatelessWidget {
  const set_question_scn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("คำถามที่พบบ่อย")),
      body: ListView(
        children: [
          ExpansionTile(
            title: Text("Q: Flutter คืออะไร?"),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  "A: Flutter คือ framework ที่ใช้ในการพัฒนาแอปพลิเคชันได้ ",
                ),
              ),
            ],
          ),

          ExpansionTile(
            title: Text("Q:แอปพลิเคชันนี้ใช้ภาษาอะไรในการสร้าง"),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text("A: ภาษา Dart "),
              ),
            ],
          ),

          ExpansionTile(
            title: Text("Q:แอปนี้คืออะไร"),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  "A: เป็นแอพพลิเคชันทำเพื่อเป็นการจำลองการจองห้องพัก",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
