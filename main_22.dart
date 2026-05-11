import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("ClipRect kullanımı"),
        ),
        body: Center(
          child: ClipRect(
            child: Align(
              alignment: Alignment.topCenter,
              heightFactor: 0.5,
              widthFactor: 0.5,
              child: Image.asset("images/1.jpg"),
            ),
          ),
        ),
      ),
    ),
  );
}