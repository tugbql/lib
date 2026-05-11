import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("SnackBar"),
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
  final snackBar = SnackBar(
    duration: Duration(seconds: 3),
    content:Text("bu bir SnackBar mesajıdır"),
    action:SnackBarAction(
     textColor:Colors.white,
     label: "",
     onPressed: (){},
     ),
  );
  @override
  Widget build(BuildContext content){
    return Center(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
        child: Text("tıklaınız",
        style: TextStyle(fontSize: 20),
        ),
        onPressed: (){
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        },
        ),
    );
  }
}