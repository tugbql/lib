import 'package:ders_flutter/main.dart';
import 'package:flutter/material.dart';
import 'package:ders_flutter/ornekler/insan.dart';
import 'package:ders_flutter/ornekler/kullanici.dart';
import 'package:ders_flutter/ornekler/turuncu_sayfa.dart';

void main()=> runApp(MyApp());

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context){
return MaterialApp(
  home: Anasayfa(),
);
  }
}


class Anasayfa extends StatelessWidget{
  Insan insan_1=Insan(ad:"Oğuz", yas:40);
  Kullanici kullanici_1=Kullanici(k_adi:"Oğuz");
  @override 
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.yellow,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: Text("Ana Sayfa"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text("Ana Sayfa",
            style: TextStyle(color: Colors.white,fontSize: 20),
            ),
            ElevatedButton(
               child: Text("Turuncu Sayfa"),
               onPressed: () {
                 Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context)=>TuruncuSayfa(
                      insan:insan_1,
                      k_ici:kullanici_1,
                    ),
                    ),
                 );
               },
               ),
          ],
        ),
      ),
    );
  }
}