import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("ClipPath kullanımı"),
        ),
        body: Center(
          child: ClipPath(
            clipper: OzelClipper(),
            child: Container(
              color: Colors.green,
              width: double.infinity,
              height: 200.0,
            ),
          ),
            ),
          ),
    ),
  );
}
class OzelClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size){
    final path= Path();
    path.lineTo(0.0, size.height);
    path.lineTo(size.width, size.height);
    return path;
  }

  @override
  bool shouldReclip(OzelClipper oldClipper)  => false;
}