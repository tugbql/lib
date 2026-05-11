import 'package:flutter/material.dart';

class KirmiziSayfa extends StatelessWidget{

  static String routeName1='/routeKirmizi';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red,
      appBar: AppBar(
        title: Text("KIRMIZI SAYFA"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text("Kullanıcı Adınız:"),
            ElevatedButton(
              child: Text("GERİ"),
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