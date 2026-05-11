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
          onPressed: () {
            print("Floating action buttona tıklandı");
          },
          child: Icon(Icons.add),
        ),
         body: Deneme(),
      ),
    ),
  );
}

class Deneme extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: MediaQuery.of(context).size.width / 2,
        height: 100,
        child: const Center(
          child: Text(
            'StatelessWidget',
            style: TextStyle(fontSize: 25),
          ),
        ),
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
      ),
    );
  }
}