import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SliderKullanimi(),
    );
  }
}

class SliderKullanimi extends StatefulWidget {
  @override
  _SliderKullanimiState createState() => _SliderKullanimiState();
}

class _SliderKullanimiState extends State<SliderKullanimi> {
  double sliderDegeri = 1;
  Color? renk;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: renk,
      appBar: AppBar(
        title: Text("Slider Kullanımı"),
      ),
      body: Center(
        child: Slider(
          activeColor: Colors.black,
          inactiveColor: Colors.black,
          min: 1,
          max: 5,
          divisions: 5,
          value: sliderDegeri,
          onChanged: (deger) {
            setState(() {
              sliderDegeri = deger;
              if (sliderDegeri > 1 && sliderDegeri < 2) {
                renk = Colors.blue.shade100;
              } else if (sliderDegeri >= 2 && sliderDegeri < 3) {
                renk = Colors.blue.shade300;
              } else if (sliderDegeri >= 3 && sliderDegeri < 4) {
                renk = Colors.blue.shade500;
              } else if (sliderDegeri >= 4 && sliderDegeri <= 5) {
                renk = Colors.blue.shade700;
              } else {
                renk = Colors.white;
              }
              print(sliderDegeri.toString());
            });
          },
        ),
      ),
    );
  }
}