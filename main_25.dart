import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("ClipOval kullanımı"),
        ),
        body: Center(
          child:ClipOval(
            child: Container(
              color: Colors.blue,
              width: 300.0,
              height: 300.0,
              child: Image.asset("images/2.jpg",
              fit: BoxFit.cover, 
              ),
            ),
          ),
        ),
      ),
    ),
  );
}