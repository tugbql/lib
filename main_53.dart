import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Checkbox İşlemleri"),
        ),
        body: CheckboxKullanimi(),
      ),
    );
  }
}

class CheckboxKullanimi extends StatefulWidget {
  @override
  _CheckboxKullanimiState createState() => _CheckboxKullanimiState();
}

class _CheckboxKullanimiState extends State<CheckboxKullanimi> {
  bool checkBox_1 = false;
  bool checkBox_2 = false;
  bool checkBox_3 = false;
  String check_1 = "";
  String check_2 = "";
  String check_3 = "";

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        children: [
          Text(
            "Hobilerinizi Seçiniz: ",
            style: TextStyle(fontSize: 20),
          ),
          SizedBox(
            height: 20,
          ),
          CheckboxListTile(
            value: checkBox_1,
            onChanged: (secildi) {
              setState(() {
                checkBox_1 = secildi!;
              });
            },
            title: Text("Kitap okumak"),
            activeColor: Colors.blue,
            checkColor: Colors.red,
          ),
          SizedBox(
            height: 20,
          ),
          CheckboxListTile(
            value: checkBox_2,
            onChanged: (secildi) {
              setState(() {
                checkBox_2 = secildi!;
              });
            },
            title: Text("TV İzlemek"),
            activeColor: Colors.blue,
            checkColor: Colors.red,
          ),
          SizedBox(
            height: 20,
          ),
          CheckboxListTile(
            value: checkBox_3,
            onChanged: (secildi) {
              setState(() {
                checkBox_3 = secildi!;
              });
            },
            title: Text("Gezmek"),
            activeColor: Colors.blue,
            checkColor: Colors.red,
          ),
          SizedBox(
            height: 20,
          ),
          ElevatedButton(
            onPressed: () {
              if (checkBox_1) {
                setState(() {
                  check_1 = "Kitap okumak";
                });
              }
              if (checkBox_2) {
                setState(() {
                  check_2 = "TV İzlemek";
                });
              }
              if (checkBox_3) {
                setState(() {
                  check_3 = "Gezmek";
                });
              }
            },
            child: Text(
              "Gönder",
              style: TextStyle(fontSize: 25),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Container(
            child: Column(
              children: [
                Text(check_1),
                SizedBox(height: 5),
                Text(check_2),
                SizedBox(height: 5),
                Text(check_3),
              ],
            ),
          ),
        ],
      ),
    );
  }
}