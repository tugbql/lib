import 'package:flutter/material.dart';
import 'package:ders_flutter/ornekler/SliverChildDelegateSabitListe.dart';

void main() => runApp(
  MaterialApp(
    debugShowCheckedModeBanner: true,
    home: Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.purple.shade300,
        title: Text( "Liste Çeşitleri"),
      ),
      body: SliverChildDelegateSabitListe(),
    ),
  ),
);
/////////////////////////////////////////////////////////////////////////////////////////////
import 'package:flutter/material.dart';

class SliverChildDelegateSabitListe extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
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
        SliverList(
          delegate: SliverChildListDelegate(
          listeElemanlari(),
         ),
        ),
      ],
    );
  }
}
List<Widget> listeElemanlari() {
  return[
    Container(
      height: 100,
      color: Colors.blueGrey.shade100,
      alignment: Alignment.center,
      child: Text("Kısım-1",
      style: TextStyle(fontSize: 16),
      textAlign: TextAlign.center,
      ),
    ),
    Container(
      height: 100,
      color: Colors.blueGrey.shade200,
      alignment: Alignment.center,
      child: Text("Kısım-2",
      style: TextStyle(fontSize: 16),
      textAlign: TextAlign.center,
      ),
    ),   
     Container(
      height: 100,
      color: Colors.blueGrey.shade300,
      alignment: Alignment.center,
      child: Text("Kısım-3",
      style: TextStyle(fontSize: 16),
      textAlign: TextAlign.center,
      ),
    ),    
    Container(
      height: 100,
      color: Colors.red.shade100,
      alignment: Alignment.center,
      child: Text("Kısım-4",
      style: TextStyle(fontSize: 16),
      textAlign: TextAlign.center,
      ),
    ),
    Container(
      height: 100,
      color: Colors.red.shade200,
      alignment: Alignment.center,
      child: Text("Kısım-5",
      style: TextStyle(fontSize: 16),
      textAlign: TextAlign.center,
      ),
    ),
    Container(
      height: 100,
      color: Colors.blueGrey.shade300,
      alignment: Alignment.center,
      child: Text("Kısım-6",
      style: TextStyle(fontSize: 16),
      textAlign: TextAlign.center,
      ),
    ),
    Container(
      height: 100,
      color: Colors.green.shade100,
      alignment: Alignment.center,
      child: Text("Kısım-7",
      style: TextStyle(fontSize: 16),
      textAlign: TextAlign.center,
      ),
    ),
  ];
}