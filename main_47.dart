import 'package:flutter/material.dart';
import 'package:ders_flutter/ornekler/tab_ornek.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'tab kullanımı',
      debugShowCheckedModeBanner: false,
      home: TabOrnek(),
    );
  }
}