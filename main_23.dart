import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("ClipRRect kullanımı"),
        ),
        body: Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20.0),
            child: Container(
              color: Colors.blue,
              width: 300.0,
              height: 200.0,
              child: Image.asset("images/2.jpg", 
              fit: BoxFit.cover,),
            ),
          ),
        ),
      ),
    ),
  );
}