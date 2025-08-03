import 'dart:collection';

import 'package:flutter/material.dart';

class set_account extends StatefulWidget {
  const set_account({super.key});

  @override
  State<set_account> createState() => _set_accountState();
}

class _set_accountState extends State<set_account> {
  String name = "Boonyalit";
  String last_name = "Goolnoi";
  String phone_num = "0123456789";
  bool edit_text = false;
  TextEditingController _ctrl_name = TextEditingController();
  TextEditingController _ctrl_lname = TextEditingController();
  TextEditingController _ctrl_phone = TextEditingController();

 

  @override
  void initState() {
    super.initState();
    _ctrl_name.text = name;
     _ctrl_lname.text = last_name;
    _ctrl_phone.text = phone_num;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "info",
      home: Scaffold(
        appBar: AppBar(
          title: const Text("บัญชี"),
          backgroundColor: Colors.grey,
        ),

        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
           
            if(edit_text)...[
              TextField(
                maxLength: 40,
                controller: _ctrl_name,
                decoration: InputDecoration(
                  labelText: "แก้ไขชื่อ",
                ),
              ),
              TextField(
                maxLength: 40,
                controller: _ctrl_lname,
                decoration: InputDecoration(
                  labelText: "แก้ไขนามสกุล",
                ),
              ),
              TextField(
                maxLength: 10,
                controller: _ctrl_phone,
                decoration: InputDecoration(
                  labelText: "แก้ไขเบอร์โทรศัพท์",
                ),
              )
            ]else...[
              
              Text("ชื่อ : $name",
               style: TextStyle(fontSize: 20), 
               ),
              
              SizedBox(height: 10,),

              Text("นามสกุล : $last_name",
                style:  TextStyle(fontSize: 20),
              ),

              SizedBox(height: 10,),

              Text("เบอร์โทรศัพท์ : $phone_num",
                style:  TextStyle(fontSize: 20),
              )
            
            ],
              
            
            FilledButton(onPressed: () {
                setState(() {
                  if (edit_text){
                    name = _ctrl_name.text;
                    last_name = _ctrl_lname.text;
                    phone_num = _ctrl_phone.text;
                  
                  }
                    edit_text = !edit_text;
                });
                
            }, child: set_text(edit_text)),



          ],
        ),
      ),
    );
  }
}

Text set_text(bool bl) {
  if (bl) {
    return Text('บันทึก');
  } else {
    return Text('แก้ไข');
  }
}
