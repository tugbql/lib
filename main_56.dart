import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SwitchKullanimi(),
    );
  }
}

class SwitchKullanimi extends StatefulWidget {
  @override
  _SwitchKullanimiState createState() => _SwitchKullanimiState();
}

class _SwitchKullanimiState extends State<SwitchKullanimi> {
  bool switchDurumu = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: switchDurumu ? Colors.white : Colors.black,
        title: Text(
          switchDurumu ? "Günaydın" : "İyi Akşamlar",
          style: TextStyle(
            color: switchDurumu ? Colors.black : Colors.white,
          ),
        ),
      ),
      body: Center(
        child: Container(
          height: 100,
          width: 160,
          child: SwitchListTile(
            value: switchDurumu,
            onChanged: (durum) {
              setState(() {
                switchDurumu = durum;
              });
            },
            title: Text(switchDurumu ? "Açık" : "Kapalı"),
          ),
        ),
      ),
    );
  }
}