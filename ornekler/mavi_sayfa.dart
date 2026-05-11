import 'package:flutter/material.dart';
import 'kullanici_1.dart';
import 'kirmizi_sayfa.dart';

class MaviSayfa extends StatelessWidget{
  static String routeName='/routeMavi';
  Kullanici1 kullanici;

  @override
  Widget build(BuildContext context){
   Kullanici1 gelenBilgi =
    ModalRoute.of(context)!.settings.arguments as Kullanici1;

    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        centerTitle: true,
        title: Text("MAVİ SAYFA"),

      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text("Kullanıcı adınız: ${gelenBilgi.kullaniciAdi}"),
            SizedBox(height: 5,),
            Text("Mail Adresiniz: ${gelenBilgi.mail}"),

            ElevatedButton(
              child: Text("Kırmızı Sayfaya Git"),
              onPressed: (){
                Navigator.push(
                  context, 
                  MaterialPageRoute(
                    builder: (context)=>KirmiziSayfa(

                    )));},
            ),

            ElevatedButton(
              child: Text("Geri"),
              onPressed: () {
                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
    );
  }
}