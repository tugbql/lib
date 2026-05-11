import 'package:flutter/material.dart';

class Expansiontile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Expansion Tile"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0),
        child: ListView(
          children: <Widget>[
            SizedBox(height: 20.0),

            ExpansionTile(
              title: Text(
                "Okulumuz",
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              children: <Widget>[
                buildExpansionTile(
                  "İdari Kadro",
                  "Müdür ve Müdür Yardımcıları",
                ),
                buildExpansionTile(
                  "Öğretmenlerimiz",
                  "Meslek ve Kültür Öğretmenleri",
                ),
              ],
            ),

            ExpansionTile(
              title: Text(
                "Bölümlerimiz",
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              children: <Widget>[
                buildExpansionTile(
                  "Bilişim Teknolojileri",
                  "Ağ Sistemleri ve Yazılım",
                ),
                buildExpansionTile(
                  "Elektrik-Elektronik Teknolojileri",
                  "Ev aletleri ve Görüntüleme Sistemleri",
                ),
                buildExpansionTile(
                  "Biyomedikal Teknolojileri",
                  "Hastane Elektroniği",
                ),
                buildExpansionTile(
                  "Yenilenebilir Teknolojiler",
                  "Rüzgar Enerjisi",
                ),
              ],
            ),

            buildExpansionTile(
              "Projelerimiz",
              "Tüm projelere ulaşabilirsiniz",
            ),

            buildExpansionTile(
              "İletişim",
              "İletişim bilgilerinize ulaşabilirsiniz",
            ),
          ],
        ),
      ),
    );
  }

  ExpansionTile buildExpansionTile(String baslik, String altBilgi) {
    return ExpansionTile(
      title: Text(
        baslik,
        style: TextStyle(
          fontSize: 18.0,
          fontWeight: FontWeight.bold,
        ),
      ),
      children: <Widget>[
        ListTile(
          title: Text(altBilgi),
        ),
      ],
    );
  }
}