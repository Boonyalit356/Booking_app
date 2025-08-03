import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class his_booking_scn extends StatelessWidget {
  const his_booking_scn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: const Text("ประวัติการจอง"),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Text(
          "ไม่มีประวัติการจอง",
          //style: GoogleFonts.kanit(fontSize: 15),)
          style: TextStyle(fontSize: 15),
        ),
      ),
    );
  }
}
