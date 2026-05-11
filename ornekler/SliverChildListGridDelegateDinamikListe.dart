import 'package:flutter/material.dart';


class SliverChildListGridDelegateDinamikListe extends
StatelessWidget{
  List isimler=["Hakan","Burak","Ebru","Veli","Ali","Ayşe","Rahmi","Oğuz","Necmi"];

  @override
  Widget build(BuildContext context){
    return CustomScrollView(
      slivers: <Widget>[
        SliverAppBar(
          pinned: true,
          centerTitle: true,
          backgroundColor: Colors.deepPurple,
          expandedHeight: 200,

          title: Text("Siliver App Bar Sabit Liste",
          style: TextStyle(color: Colors.red),
          ),
          flexibleSpace: FlexibleSpaceBar(
            centerTitle: true,
            title: Text("Siliver App Bar Sabit Liste",
            style: TextStyle(color: Colors.red),
            ),
            background: Image.asset("assets/images/ballica.jpg",
            fit: BoxFit.cover,
            ),
          ),
        ),
        SliverGrid(
          gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
          delegate: SliverChildBuilderDelegate(listeElemanlari,childCount:isimler.length),
         ),
      ],
    );
  }
   
   Widget listeElemanlari(BuildContext context, int index){
    return Container(
      height: 100,
      color: Colors.blueGrey[index*100],
      alignment: Alignment.center,
      child: Text(isimler[index],
      style: TextStyle(fontSize: 16),
      textAlign: TextAlign.center,
      ),
    );
   }
}