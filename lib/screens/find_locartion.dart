import 'package:appbooking/screens/detail_hotel.dart';
import 'package:flutter/material.dart';

class find_location extends StatefulWidget {
  const find_location({super.key});

  @override
  State<find_location> createState() => _find_locationState();
}

class _find_locationState extends State<find_location> {
  String? sel_province;

  final List<String> provinces = ['กรุงเทพ', 'นครปฐม', "สุพรรณบุรี"];

  final List<Map<String, dynamic>> data_hotel = [
    {'name': 'โรงแรม A', 'province': 'กรุงเทพ', 'price': 1500},
    {'name': 'โรงแรม B', 'province': 'กรุงเทพ', 'price': 2000},
    {'name': 'รีสอร์ท C', 'province': 'กรุงเทพ', 'price': 3000},
    {'name': 'โรงแรม D', 'province': 'นครปฐม', 'price': 2000},
    {'name': 'โรงแรม E', 'province': 'สุพรรณบุรี', 'price': 2700},
  ]; //สมมติก่อน

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>>? data_hotel_sel = [];
    if (sel_province != null) {
      for (var accommodation in data_hotel) {
        if (accommodation['province'] == sel_province) {
          data_hotel_sel.add(accommodation);
        }
      }
    } else {
      data_hotel_sel = [
        {'name': 'ไม่มี', 'province': '-', 'price': 0000},
      ];
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('เลือกที่พัก'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButton<String>(
              value: sel_province,
              hint: Text("เลือกจังหวัด"),
              isExpanded: true,
              items: provinces.map((key) {
                return DropdownMenuItem(value: key, child: Text(key));
              }).toList(),
              onChanged: (ValueKey) {
                setState(() {
                  sel_province = ValueKey;
                });

                print(ValueKey);
              },
            ),

            if (sel_province != null) ...[
              SizedBox(height: 20),

              Expanded(
                child: ListView.builder(
                  itemCount: data_hotel_sel.length,
                  itemBuilder: (BuildContext context, int index) {
                    return ListTile(
                      title: Text(data_hotel_sel?[index]['name']),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => detail_ht(hotel_name: "je"),
                          ),
                        );
                        print("Your click");
                      },
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
