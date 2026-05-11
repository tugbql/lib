import 'package:flutter/material.dart';

class Containerlar extends StatelessWidget {
  String yazi;
  Color renk;
  Containerlar({required this.yazi, required this.renk});
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      color: renk,
      child: Text(
        yazi,
        textAlign: TextAlign.center,
      ),
    );
  }
}