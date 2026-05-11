import 'package:ders_flutter/main_39.dart';
import 'package:flutter/material.dart';

class SliverChildBuilderDelegateDinamikListe extends
StatelessWidget
{
  List
  isimler=["Hakan","Bilal","Esra","Veli","Ali","Ayşe","Halil","Resul","Necmi"];

  @override
  Widget build(BuildContext context){
    return CustomScrollView(
      slivers: <Widget>[
        SliverAppBar(
          centerTitle: true,
          pinned: true,
          backgroundColor: Colors.deepPurple,
          expandedHeight: 250,
          flexibleSpace: FlexibleSpaceBar(
            background: Image.asset("images/ballica.jpg",
            fit: BoxFit.cover,
            ),
            title: Text(
              "Siliver App Bar Dinamik Liste",
              style: TextStyle(color: Colors.red),
            ),
            centerTitle: true,
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(listeElemanlari,
            childCount: isimler.length),
            ),
      ],
    );
  }

  Widget listeElemanlari(BuildContext context , int index){
    return
    Container(
      height: 100,
      color: Colors.blueGrey[100*index],
      alignment: Alignment.center,
      child: Text(isimler[index],
      style: TextStyle(fontSize:16),
      textAlign: TextAlign.center,),
    );
  }
}