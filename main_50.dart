import 'package:flutter/material.dart';
import 'package:ders_flutter/ornekler/tab_page_selector.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Stack Kullanımı",
      home: Scaffold(
        appBar: AppBar(title: Text("STACK KULLANIMI İLE SLIDER")),
        body: TabPageControllerKullanimi(),
      ),
    );
  }
}