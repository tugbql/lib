import 'package:flutter/material.dart';
import 'ornekler/personel.dart';

void main() {
  runApp(
    MyApp(),
  );
}

class MyApp extends StatelessWidget{
  List<Personel> personeller=[
    Personel(adi:"Ali",soyadi:"Dursun",birimi:"Muhasebe"),
    Personel(adi:"Ahmet",soyadi:"Aydın",birimi:"Üretim"),
    Personel(adi:"Hatice",soyadi:"Yaman",birimi:"Üretim"),
    Personel(adi:"Alya",soyadi:"Sancak",birimi:"Muhasebe"),
    Personel(adi:"Mehmet",soyadi:"Şafak",birimi:"Satış"),
    Personel(adi:"Mustafa",soyadi:"Can",birimi:"Satış"),
    Personel(adi:"Hakan",soyadi:"Gül",birimi:"Satış"),
    Personel(adi:"Caner",soyadi:"Demir",birimi:"Satış"),
    Personel(adi:"Levent",soyadi:"Ufuk",birimi:"Satış"),
    Personel(adi:"Hakkı",soyadi:"Bayram",birimi:"Satış"),
    Personel(adi:"Aysel",soyadi:"Çelik",birimi:"Stış"),
    ];

    @override
    Widget build(BuildContext contex){
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          appBar: AppBar(title: Text("ListView BUilder Kullanımı"),),
          body: ListView.builder(
            itemCount: personeller.length,
            itemBuilder: (context, index){
return ListTile(
  leading: Icon(Icons.account_box),
  title: Text(personeller[index].adi + " " + personeller[index].soyadi),
  subtitle: Text(personeller[index].birimi),
);
          }
        ),
      ),
      );
    }
  }
