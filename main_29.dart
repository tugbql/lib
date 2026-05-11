import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("ListView Kullanımı"),
        ),
        body: ListView(
          children: [
            listTile("Ali Yıldırım", "aliyildirim@mail.com"),
            SizedBox(height: 20.0),
            listTile("Ayşe Yıldırım", "ayseyildirim@mail.com"),
            SizedBox(height: 20.0),
            listTile("Aykut Yıldırım", "aykutyildirim@mail.com"),
            SizedBox(height: 20.0),
            listTile("Hakan Yaman", "hakanyaman@mail.com"),
            SizedBox(height: 20.0),
            listTile("Aynur Yaman", "aynuryaman@mail.com"),
            SizedBox(height: 20.0),
            listTile("Canan Duman", "cananduman@mail.com"),
            SizedBox(height: 20.0),
            listTile("Halil Gönül", "halilgonul@mail.com"),
            SizedBox(height: 20.0),
            listTile("Recep Gönül", "recepgonul@mail.com"),
            SizedBox(height: 20.0),
            listTile("Burak Aydın", "burakaydin@mail.com"),
            SizedBox(height: 20.0),
          ],
        ),
      ),
    ),
  );
}

ListTile listTile(String adiSoyadi, String mail) {
  return ListTile(
    leading: Icon(Icons.account_box),
    title: Text(adiSoyadi),
    subtitle: Text(mail),
    trailing: Icon(Icons.mail),
    onTap: () {
      print("ListTile Tıklandı");
    },
  );
}