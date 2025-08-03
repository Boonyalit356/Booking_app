import 'package:appbooking/screens/infouser.dart';
import 'package:appbooking/screens/mainmenu.dart';
import 'package:appbooking/screens/setting_account.dart';
import 'package:appbooking/screens/setting_policy.dart';
import 'package:appbooking/screens/setting_question.dart';
import 'package:appbooking/screens/settting.dart';
import 'package:appbooking/screens/start.dart';

import 'package:flutter/material.dart';

void main() {
  runApp(const Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "myhome",
      home: Scaffold(body: start_scn()),

    );
  }
}
