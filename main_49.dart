import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Kaydırılabilir Sayfalar",
      home: Scaffold(
        appBar: AppBar(title: Text("PAGEVIEW KULLANIMI")),
        body: MyStatelessWidget(),
      ),
    );
  }
}
class MyStatelessWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = PageController(initialPage: 0);
    return PageView(
      scrollDirection: Axis.horizontal,
      controller: controller,
      children: [
        Container(
          height: double.infinity,
          width: double.infinity,
          color: Colors.red,
          child: Center(
            child: Text(
              "Kırmızı Sayfa",
              style: TextStyle(fontSize: 25, color: Colors.black),
            ),
          ),
        ),
        Container(
          height: double.infinity,
          width: double.infinity,
          color: Colors.green,
          child: Center(
            child: Text(
              "Yeşil Sayfa",
              style: TextStyle(fontSize: 25, color: Colors.black),
            ),
          ),
        ),
        Container(
          height: double.infinity,
          width: double.infinity,
          color: Colors.yellow,
          child: Center(
            child: Text(
              "Sarı Sayfa",
              style: TextStyle(fontSize: 25, color: Colors.black),
            ),
          ),
        ),
      ],
    );
  }
}