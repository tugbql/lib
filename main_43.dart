import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Drawer Menu"),
      ),
      drawer: Drawer(
        child: Column(
          children: <Widget>[
            UserAccountsDrawerHeader(
              accountName: Text("ALİ VELİ"),
              accountEmail: Text("aliveli@aliveli.com"),
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage("images/ballica.jpg"),
              ),
            ),
            Expanded(
              child: ListView(
                children: <Widget>[
                  buildDrawer(
                    tiklananMenu: "Ana Sayfa Tıklandı",
                    menu: "Ana Sayfa",
                    avatar: Icons.home,
                  ),
                  buildDrawer(
                    tiklananMenu: "Profil Sayfası Tıklandı",
                    menu: "Profil",
                    avatar: Icons.account_box,
                  ),
                  buildDrawer(
                    tiklananMenu: "İletişim Sayfası Tıklandı",
                    menu: "İletişim",
                    avatar: Icons.phone,
                  ),
                  buildDrawer(
                    tiklananMenu: "Hakkımızda Sayfası Tıklandı",
                    menu: "Hakkımızda",
                    avatar: Icons.info,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildDrawer({
  required String tiklananMenu,
  required String menu,
  required IconData avatar,
}) {
  return InkWell(
    splashColor: Colors.blue,
    onTap: () {
      print(tiklananMenu);
    },
    child: ListTile(
      leading: Icon(
        avatar,
        color: Colors.blue,
      ),
      title: Text(menu),
      trailing: Icon(
        Icons.chevron_right,
        color: Colors.blue,
      ),
    ),
  );
}