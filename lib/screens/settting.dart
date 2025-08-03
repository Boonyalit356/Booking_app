import 'package:appbooking/screens/setting_account.dart';
import 'package:appbooking/screens/setting_policy.dart';
import 'package:appbooking/screens/setting_question.dart';
import 'package:appbooking/screens/start.dart';
import 'package:flutter/material.dart';

class setting_scn extends StatelessWidget {
  const setting_scn({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "setting",
      home: Scaffold(
        appBar: AppBar(
          title: Text("ตั้งค่า"),
          backgroundColor: Colors.greenAccent,
        ),

        body: Column(
          children: [
            TextButton(onPressed: () {
              Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => set_account(),
                      ),
                    );
            }, child: Text("บัญชี")),

            TextButton(onPressed: () {
                Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => set_policy(),
                      ),
                    );
            }, child: Text("นโยบาย")),

            TextButton(onPressed: () {
                Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => set_question_scn(),
                      ),
                    );
            }, child: Text("คำถามที่พบบ่อย")),

            TextButton(onPressed: () {
                Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => start_scn(),
                      ),
                    );
            }, child: Text("ออกจากระบบ")),
          ],
        ),
      ),
    );
  }
}
