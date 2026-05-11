import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Mail ve Şifre İşlemleri"),
        ),
        body: TextIslemleri_1(),
      ),
    );
  }
}

class TextIslemleri_1 extends StatefulWidget {
  @override
  _TextIslemleri_1State createState() => _TextIslemleri_1State();
}

class _TextIslemleri_1State extends State<TextIslemleri_1> {
  final _formAnahtari = GlobalKey<FormState>();
  String? email, sifre, dogruEmail, dogruSifre;
  String? secilenArac; // Dropdown için değişken

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16.0),
      children: [
        Form(
          key: _formAnahtari,
          child: Column(
            children: [
              // --- EMAIL ALANI ---
              TextFormField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "Emailinizi Giriniz",
                  labelText: "Email",
                  prefixIcon: Icon(Icons.mail),
                ),
                validator: (girilenDeger) {
                  if (girilenDeger!.isEmpty) {
                    return "Email alanı boş bırakılamaz";
                  } else if (!girilenDeger.contains("@")) {
                    return "Girdiğiniz Email geçersiz";
                  }
                  return null;
                },
                onSaved: (deger) {
                  email = deger;
                },
              ),
              SizedBox(height: 10),
              
              // --- ŞİFRE ALANI ---
              TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Şifrenizi Giriniz",
                  labelText: "Şifre",
                  prefixIcon: Icon(Icons.lock),
                ),
                validator: (girilenDeger) {
                  if (girilenDeger!.isEmpty) {
                    return "Şifre Alanı Boş Bırakılamaz";
                  }
                  if (girilenDeger.trim().length < 6) {
                    return "Girilen Şifre Uzunluğu Geçersiz";
                  }
                  return null;
                },
                onSaved: (deger) {
                  sifre = deger;
                },
              ),
              SizedBox(height: 30),

              // --- DROPDOWN ALANI (Son görseldeki kod) ---
              DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  items: [
                    DropdownMenuItem<String>(child: Text("Honda"), value: "honda"),
                    DropdownMenuItem<String>(child: Text("Ford"), value: "ford"),
                    DropdownMenuItem<String>(child: Text("Fiat"), value: "fiat"),
                  ],
                  onChanged: (String? secim) {
                    setState(() {
                      secilenArac = secim;
                      debugPrint("Seçilen araç= $secilenArac");
                    });
                  },
                  hint: Text("Seçiniz"),
                  value: secilenArac,
                ),
              ),
              
              SizedBox(height: 30),

              // --- GÖNDER BUTONU ---
              ElevatedButton(
                onPressed: () {
                  if (_formAnahtari.currentState!.validate()) {
                    _formAnahtari.currentState!.save();
                    setState(() {
                      dogruEmail = "Hoşgeldin " + email!;
                      dogruSifre = sifre;
                    });
                  }
                },
                child: Text(
                  "GÖNDER",
                  style: TextStyle(fontSize: 20),
                ),
              ),
              
              SizedBox(height: 30),

              // --- SONUÇ ALANI ---
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 100,
                  width: double.infinity,
                  child: Center(
                    child: Text(
                      dogruEmail == null ? "" : "$dogruEmail",
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}