import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("RadioButton İşlemleri"),
        ),
        body: RadioButtonKullanimi(),
      ),
    );
  }
}

class RadioButtonKullanimi extends StatefulWidget {
  @override
  _RadioButtonKullanimiState createState() => _RadioButtonKullanimiState();
}

class _RadioButtonKullanimiState extends State<RadioButtonKullanimi> {
  String renkler = "";
  String renk_1 = "Sarı";
  String renk_2 = "Mavi";
  String renk_3 = "Kırmızı";
  bool radio_1 = false;
  bool radio_2 = false;
  bool radio_3 = false;

  Color? seciliRenk;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 25,
        ),
        Text(
          "Bir Renk Seçiniz: ",
          style: TextStyle(fontSize: 25),
        ),
        SizedBox(
          height: 10,
        ),
        RadioListTile(
          selected: radio_1,
          value: renk_1,
          groupValue: renkler,
          onChanged: (deger) {
            setState(() {
              radio_1 = true;
              renkler = deger!;
            });
          },
          title: Text("Sarı"),
        ),
        SizedBox(
          height: 10,
        ),
        RadioListTile(
          selected: radio_2,
          value: renk_2,
          groupValue: renkler,
          onChanged: (deger) {
            setState(() {
              radio_2 = true;
              renkler = deger!;
            });
          },
          title: Text("Mavi"),
        ),
        SizedBox(
          height: 10,
        ),
        RadioListTile(
          selected: radio_3,
          value: renk_3,
          groupValue: renkler,
          onChanged: (deger) {
            setState(() {
              radio_3 = true;
              renkler = deger!;
            });
          },
          title: Text("Kırmızı"),
        ),
        SizedBox(
          height: 10,
        ),
        ElevatedButton(
          onPressed: () {
            if (radio_1) {
              setState(() {
                seciliRenk = Colors.yellow;
                radio_1 = false;
              });
            }
            if (radio_2) {
              setState(() {
                seciliRenk = Colors.blue;
                radio_1 = false; // Görselde radio_1 yazıldığı için aynen korundu
              });
            }
            if (radio_3) {
              setState(() {
                seciliRenk = Colors.red;
                radio_1 = false; // Görselde radio_1 yazıldığı için aynen korundu
              });
            }
          },
          child: Text(
            "Gönder",
            style: TextStyle(fontSize: 20),
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Container(
          height: 200,
          width: 200,
          color: seciliRenk,
        ),
      ],
    );
  }
}