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
///////////////////////////////////////////////////////////////
import 'package:flutter/material.dart';
import 'package:flutter_application_1/ornekler/containerlar.dart';

class GridViewExtentKullanimi extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: 20,
      gridDelegate: 
      SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
      itemBuilder: (context, index) {
        return Container(
          alignment: Alignment.center,
          color: Colors.lime[100 * (index % 9)],
          child: Text("Bölüm ${index + 1}",
          textAlign: TextAlign.center,),
        );
      },
    );
  }
}
//////////////////////////////////////////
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