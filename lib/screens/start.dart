import 'package:appbooking/screens/infouser.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class start_scn extends StatefulWidget {
  const start_scn({super.key});

  @override
  State<start_scn> createState() => start_scnState();
}

class start_scnState extends State<start_scn> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 100),

            Image.asset("assets/images/Icon_jongjong.png"),

            SizedBox(height: 200),

            FilledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => fillInfoUser_scn()),
                );
              },
              child: //ระบบเปลี่ยนหน้าต่าง ทำ medthod
              const Text(
                "Login",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
