import 'package:flutter/material.dart';
import 'kullanici.dart';



class MorSayfa extends StatelessWidget{
  Kullanici kullanici;

  MorSayfa({required this.kullanici});


  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.purple,
      appBar: AppBar(
        centerTitle: true,
        title: Text("MOR SAYFA"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text("Kullanıcı adınız:${kullanici.k_adi}"),
            ElevatedButton(
              child: Text("SON SAYFA"),
              onPressed: (){}
            ),


            ElevatedButton(
              child: Text("GERİ"),
              onPressed: (){
                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
    );
  }
}