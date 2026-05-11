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
          child: Center(
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(40.0),
              topRight: Radius.circular(40.0),
            ),
            child: Container(
              color: Colors.blue,
              width: 300.0,
              height: 300.0,
              child: Image.asset("images/4.jpg",
              fit: BoxFit.cover,),
            ),
          ),
          ),
        ),
      ),
    ),
  );
}