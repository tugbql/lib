// import 'package:flutter/material.dart';

// void main() {
//   runApp(
// MaterialApp(
//   debugShowCheckedModeBanner: false,
//   home: Scaffold(
//     appBar: AppBar(
//       title: Text("Foto galeri"),
//     ),
//     body:Deneme()
//   ),
// ),
//   );
// }

// class Deneme extends StatefulWidget {
//   @override
//   _DenemeState createState() => _DenemeState();
// }
// class _DenemeState extends State<Deneme> {
//   int sayac=1;

// @override
//   Widget build(BuildContext context) {
//     return Center(
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             crossAxisAlignment:CrossAxisAlignment.center,
//             children: [
//               GestureDetector(
//                 child:Container(
//                   height: 30,
//                   width: 30,
//                   color:Colors.grey,
//                   child: Icon(
//                     Icons.chevron_left,
//                     size: 40.0,
//                   ),
//                 ),
//                 onTap: () {
//                   if(sayac<=0){
//                     setState(() {
//                       sayac=1;
//                     });
//                   }else{
//                     setState(() {
//                       sayac--;
//                     });
//                   }
//                 },
//               ),

//               Container(
//                 height: 200,
//                 width: 300,
//                 color:Colors.blue,
//                 child: Image.asset("images/$sayac.jpg", fit: BoxFit.cover,),
//               ),

//                GestureDetector(
//                 child:Container(
//                   height: 30,
//                   width: 30,
//                   color:Colors.grey,
//                   child: Icon(
//                     Icons.chevron_right,
//                     size: 40.0,
//                   ),
//                 ),
//                 onTap: () {
//                   if(sayac>=3){
//                     setState(() {
//                       sayac=1;
//                     });
//                   }else{
//                     setState(() {
//                       sayac++;
//                     });
//                   }
//                 },
//               )
//             ],
//           ),
//         );
//   }
// }



// import 'package:flutter/material.dart';

// void main() {
//   runApp(
// MaterialApp(
//   debugShowCheckedModeBanner: false,
//   home: Scaffold(
//     appBar: AppBar(
//       title: Text("Renk geçişi"),
//     ),
//     body:Deneme()
//   ),
// ),
//   );
// }

// class Deneme extends StatefulWidget {
//   @override
//   _DenemeState createState() => _DenemeState();
// }
// class _DenemeState extends State<Deneme> {
//   Color renk = Colors.red;
//   int sayac=1;

// @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: InkWell(
//         child: Container(
//           height: 200,
//           width: 200,
//           color: renk,
//         ),
//         onTap: (){
//           setState(() {
//             if(sayac==1){
//               renk = Colors.red;
//             }else if (sayac  == 2) {
//               renk=  Colors.green;
//             }else if(sayac == 3){
//               renk = Colors.blue;
//             }else if(sayac == 4) {
//               renk = Colors.yellow;
//             }else{
//               sayac = 0;
//             }
//             sayac++;
//           });
//         },
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Alert Dialog"),
        ),
        body: Deneme(),
      ),
    ),
  );
}

class Deneme extends StatefulWidget {
  @override
  _DenemeState createState() => _DenemeState();
}

class _DenemeState extends State<Deneme> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: Colors.greenAccent),
        child: Text(
          "SİL ",
          style: TextStyle(fontSize: 20),
        ),
        onPressed: () {
          showAlertDialog(context);
        },
      ),
    );
  }
}

showAlertDialog(BuildContext context) {
  Widget vazgecButonu = TextButton(
    child: Text("Vazgeç"),
    onPressed: () {
      Navigator.of(context).pop(); // dialog kapatır
    },
  );

  Widget silButonu = TextButton(
    child: Text("Sil"),
    onPressed: () {
      Navigator.of(context).pop(); // dialog kapatır
    },
  );

  AlertDialog alert = AlertDialog(
    title: Text("AlertDialog"),
    content: Text("Silme işlemine devam etmek istiyor musunuz?"),
    actions: [
      vazgecButonu,
      silButonu,
    ],
  );

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alert;
    },
  );
}