import 'package:flutter/material.dart';
import 'package:ders_flutter/ornekler/bottom_navigation_bar.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Bottom Navigatoin Bar Kullanımı",
      debugShowCheckedModeBanner: false,
      home: BottomNavigationBarKullanimi(),
    );
  }
}