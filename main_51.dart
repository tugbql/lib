import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TextIslemleri(),
    );
  }
}

class TextIslemleri extends StatefulWidget{
  @override
  _TextIslemleriState createState() => _TextIslemleriState();
}

class _TextIslemleriState extends State<TextIslemleri> {
  TextEditingController icerikKontrol1=TextEditingController();
  TextEditingController icerikKontrol2=TextEditingController();
  TextEditingController icerikKontrol3=TextEditingController();

List<String> isimler= [""];
@override
Widget build(BuildContext context){
  return Scaffold(
    appBar: AppBar(
      title: Text("TextField İşlemleri"),
      backgroundColor: Colors.lightBlueAccent,
    ),
    body: SingleChildScrollView(
      child: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsetsGeometry.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                labelText: "adınızı girin",
                hintText: "adınız",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(10),
                  ),
                ),
              ),

              controller: icerikKontrol1,
            ),
            ),

            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                controller: icerikKontrol2,
                decoration: InputDecoration(
                  labelText: "soyadınızı girin",
                  hintText: "soyadınız",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(10),
                    ),
                  ),
                ),
              ),
              ),

               Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                controller: icerikKontrol3,
                decoration: InputDecoration(
                  labelText: "sad textinden gelen değer",
                  hintText: "textten gelecek",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(10),
                    ),
                  ),
                ),
              ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  color: Colors.lightBlueAccent.shade100,
                  width: double.infinity,
                  height: MediaQuery.of(context).size.height/4,
                  child: Center(
                    child: ListView.builder(
                      itemCount: isimler.length,
                      itemBuilder: (BuildContext context, int index){
                        return Text(
                          "${index+1}- "+
                          isimler[index],
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        );
                      },
                      ),
                  ),
                ),
                ),

Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: <Widget>[
    ElevatedButton(,
    onPressed: (){
      setState(() {
        isimler.add(
          icerikKontrol1.text.toString() +
          " "+
          icerikKontrol2.text.toString()
        );
        icerikKontrol3 =TextEditingController(
          text: icerikKontrol1.text.toString(),
        );
      });
    }, 
    
    child: Text(
      "temizle"
    ),
    
    ),
  ],
),

        ],
      ),
    ),
  );
}
}


