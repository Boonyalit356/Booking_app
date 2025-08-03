import 'package:appbooking/screens/%E0%B9%89history_booking.dart';
import 'package:appbooking/screens/find_locartion.dart';
import 'package:appbooking/screens/settting.dart';
import 'package:flutter/material.dart';

class mainmenu_scn extends StatelessWidget {
  const mainmenu_scn({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,

      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => find_location()),
                    
                  );


                },
                child: const Text("ค้นหาห้องพัก"),
                style: ButtonStyle(
                  minimumSize: WidgetStateProperty.all(Size(200, 100)),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 100),

              FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => his_booking_scn()),
                    
                  );



                },
                child: const Text("ประวัติการจอง"),
                style: ButtonStyle(
                  minimumSize: WidgetStateProperty.all(Size(200, 100)),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 100),

              FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => setting_scn()),
                  );
                },
                child: const Text("ตั้งค่าและบัญชี"),
                style: ButtonStyle(
                  minimumSize: WidgetStateProperty.all(Size(200, 100)),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
