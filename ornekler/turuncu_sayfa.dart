import 'package:flutter/material.dart';
import 'insan.dart';
import 'kullanici.dart';
import 'mor_sayfa.dart';


class TuruncuSayfa extends StatelessWidget{
  Insan insan;
  Kullanici k_ici;
  TuruncuSayfa({required this.insan, required this.k_ici});


  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.orange,
      appBar: AppBar(
        centerTitle: true,
        title: Text("TURUNCU SAYFA"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text("Kullanıcı adınız:${insan.ad}, Yaşınız:${insan.yas}"),
            ElevatedButton(
              child: Text("Mor Sayfaya"),
              onPressed: (){
                Navigator.push(
                  context, 
                  MaterialPageRoute(
                    builder: (context) => MorSayfa(
                      kullanici: k_ici,
                      )));

              },
            ),


            ElevatedButton(
              child: Text("Geri"),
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