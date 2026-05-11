import 'package:flutter/material.dart';
import 'package:ders_flutter/ornekler/gridview_count.dart';

void main() => runApp(
  MaterialApp(
    debugShowCheckedModeBanner: true,
    home: Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.purple.shade300,
        title: Text( "GridView Extent Kullanımı"),
      ),
      body: GridViewExtentKullanimi(),
    ),
  ),
);
/////////////////////////////////////////////////////////////////
import 'package:flutter/material.dart';
import 'package:flutter_application_1/ornekler/containerlar.dart';

class GridViewExtentKullanimi extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.extent(
      maxCrossAxisExtent: 100,
      padding: EdgeInsets.all(10),
      crossAxisSpacing: 15,
      mainAxisSpacing: 25,
      reverse: true,
      children: <Widget>[
        Containerlar(
          renk: Colors.pink.shade100,
          yazi: "Kısım-1",
        ),
        Containerlar(renk: Colors.brown.shade100, yazi: "Kısım-2"),
        Containerlar(renk: Colors.orange.shade100, yazi: "Kısım-3"),
        Containerlar(renk: Colors.red.shade100, yazi: "Kısım-4"),
        Containerlar(renk: Colors.green.shade100, yazi: "Kısım-5"),
        Containerlar(renk: Colors.blue.shade100, yazi: "Kısım-6"),
        Containerlar(renk: Colors.yellow.shade100, yazi: "Kısım-7"),
        Containerlar(renk: Colors.grey.shade100, yazi: "Kısım-8"),
      ],
    );
  }
}
/////////////////////////////////////////////////////////////////////////////////
import 'package:flutter/material.dart';

class Containerlar extends StatelessWidget {
  String yazi;
  Color renk;
  Containerlar({required this.yazi, required this.renk});
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      color: renk,
      child: Text(
        yazi,
        textAlign: TextAlign.center,
      ),
    );
  }
}