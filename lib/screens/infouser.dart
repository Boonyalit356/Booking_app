import 'package:appbooking/screens/mainmenu.dart';
import 'package:flutter/material.dart';

class fillInfoUser_scn extends StatefulWidget {
  const fillInfoUser_scn({super.key});

  @override
  State<fillInfoUser_scn> createState() => _fillInfoUser_scnState();
}

class _fillInfoUser_scnState extends State<fillInfoUser_scn> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "info",
      home: Scaffold(
        appBar: AppBar(
          title: const Text("ข้อมูลการติดต่อ"),
          backgroundColor: Colors.white,
        ),

        body: Padding(
          padding: const EdgeInsets.all(15),
          child: Form(
            child: Column(
              children: [
                TextFormField(
                  maxLength: 40,
                  decoration: const InputDecoration(label: Text("ชื่อ")),
                ),

                TextFormField(
                  maxLength: 40,
                  decoration: const InputDecoration(label: Text("นามสกุล")),
                ),

                TextFormField(
                  maxLength: 10,
                  decoration: const InputDecoration(
                    label: Text("เบอร์โทรศัพท์"),
                  ),
                ),

                FilledButton(
                  onPressed: () {
                   
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => mainmenu_scn()),
                      (route) => false, // ลบทุก route ก่อนหน้า
                    );
                  },
                  child: Text("ยืนยัน"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
