import 'package:flutter/material.dart';

class BottomNavigationBarKullanimi extends StatefulWidget {
  @override
  _BottomNavigationBarKullanimiState createState() =>
      _BottomNavigationBarKullanimiState();
}

class _BottomNavigationBarKullanimiState
    extends State<BottomNavigationBarKullanimi> {
  int aktifSayfa = 0;
  List<Widget>? icerik;

  @override
  void initState() {
    super.initState();
    icerik = [
      Kayit(),
      Listele(),
      Bul(),
      Guncelle(),
      Sil(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: icerik![aktifSayfa],
      bottomNavigationBar: BottomNavigationBar(
        selectedFontSize: 18, //Seçili sekmenin yazı boyutu
        selectedIconTheme: IconThemeData(size: 50), //Seçili sekmenin icon boyutu
        iconSize: 20, //iconların seçili olmayan boyutları
        currentIndex: aktifSayfa, //O an seçili olan butonun index numarası
        type: BottomNavigationBarType.fixed, //4'ten fazla icon kullanıldığı için butona sığdırma
        backgroundColor: Colors.blue, //Bar'ın arka plan rengi
        selectedItemColor: Colors.black, //Seçili icon rengi
        unselectedItemColor: Colors.white, //Seçili olmayan iconların rengi

        //Buton elemanlarını tek tek oluşturuyoruz
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle),
            label: " Kayıt",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.supervisor_account),
            label: "Listele",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Bul",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.update),
            label: "Güncelle",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.delete),
            label: "Sil",
          ),
        ],
        //O an tıklanan butonun index numarasını alıp aktif sayfa olarak görüntülüyoruz
        onTap: (int tiklananButonIndex) {
          setState(() {
            aktifSayfa = tiklananButonIndex;
          });
        },
      ),
    );
  }
}

///----SAYFALAR----///

class Kayit extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Kayıt Sayfası"),
      ),
      body: Center(
        child: Text(
          "Kayıt Sayfası",
          style: TextStyle(fontSize: 25),
        ),
      ),
    );
  }
}

class Listele extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Listeleme Sayfası"),
      ),
      body: Center(
        child: Text(
          "Listeleme Sayfası",
          style: TextStyle(fontSize: 25),
        ),
      ),
    );
  }
}

class Bul extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bulma Sayfası"),
      ),
      body: Center(
        child: Text(
          "Bulma Sayfası",
          style: TextStyle(fontSize: 25),
        ),
      ),
    );
  }
}

class Guncelle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Güncelleme Sayfası"),
      ),
      body: Center(
        child: Text(
          "Güncelleme Sayfası",
          style: TextStyle(fontSize: 25),
        ),
      ),
    );
  }
}

class Sil extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Silme Sayfası"),
      ),
      body: Center(
        child: Text(
          "Silme Sayfası",
          style: TextStyle(fontSize: 25),
        ),
      ),
    );
  }
}