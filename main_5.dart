import 'package:flutter/material.dart';

void main() {
  runApp(


MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
         appBar: AppBar(
          title: Text("floating action button"),
        ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: (){
          debugPrint("butona tıklandı");
        },
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        tooltip: 'artım',
        child: Icon(Icons.favorite),
        ),
        ),
    ),
    );
  }

