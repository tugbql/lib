import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("ListTile kullanımı"),
        ),
        body: Column(
          children: [
            listTile("Ali Yıldırım", "aliyildirim@mail.com"),
            SizedBox(height: 10.0),

            listTile("Ayşe Yıldırım", "ayseyildirim@mail.com"),
            SizedBox(height: 10.0),

            listTile("Aykut Yildirim", "aykutyildirim@mail.com"),
            SizedBox(height: 10.0),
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