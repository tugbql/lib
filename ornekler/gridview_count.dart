import 'package:flutter/material.dart';
import 'package:flutter_application_1/ornekler/containerlar.dart';

class GridViewExtentKullanimi extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: 20,
      gridDelegate: 
      SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
      itemBuilder: (context, index) {
        return Container(
          alignment: Alignment.center,
          color: Colors.purple[100 * (index % 9)],
          child: Text("Bölüm ${index + 1}",
          textAlign: TextAlign.center,),
        );
      },
    );
  }
}