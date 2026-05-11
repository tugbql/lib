import 'dart:io';

import 'package:flutter/material.dart';
import 'package:ders_flutter/ornekler/kirmizi_sayfa.dart';
import 'package:ders_flutter/ornekler/kullanici_1.dart';
import 'package:ders_flutter/ornekler/mavi_sayfa.dart';

void main()=> runApp(MyApp());

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context){
return MaterialApp(
  initialRoute: '/',

  routes: {
    '/':(context)=>AnaSayfa(),
    MaviSayfa.routeName:(context)=> MaviSayfa(),

    KirmiziSayfa.routeName1:(context)=> KirmiziSayfa(),
  },

);
  }
}

class AnaSayfa extends StatelessWidget{
  final Kullanici1 kullanici_1= Kullanici1(
    kullaniciAdi:"Ahmet", mail: "ahmet@mail.com");

    @override
    Widget build(BuildContext context){
      return Scaffold(
        backgroundColor: Colors.white,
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
                style: TextStyle(color: Colors.black87,fontSize: 20),
                ),

                ElevatedButton(
                  child: Text("Mavi Sayfaya Git"),
                  onPressed: (){
                    Navigator.pushNamed(
                      context, MaviSayfa.routeName,arguments: kullanici_1);
                  },
                ),
              ],
            ),
          ),
        );
        }
}