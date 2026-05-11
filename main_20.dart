import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Simple Dialog"),
        ),
        body: Deneme(),
      ),
    ),
  );
}

class Deneme extends StatefulWidget {
  @override
  _DenemeState createState() => _DenemeState();
}

class _DenemeState extends State<Deneme> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: InkWell(
        child: Icon(
          Icons.photo_camera,
          size: 70,
        ),
        onTap: () {
          SimpleDialog();
        },
      ),
    );
  }

  SimpleDialog() {
    return showDialog(
      context: context,
      builder: (context) {
        return SimpleDialog(
          backgroundColor: Colors.blue.shade200,
          title: Text("fotoğraf seçimi"),
          children: [
            SimpleDialogOption(
              child: Text("fotoğraf çek"),
              onPressed: () {},
            ),
            SimpleDialogOption(
              child: Text("galeriden yükle"),
          ],
        );
      },
    );
  }
}