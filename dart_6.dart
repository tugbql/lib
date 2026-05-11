// import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         body: Center(
//           child: Text(""),
//         ),
//       ),
//     );
//   }
// }








// import 'package:flutter/material.dart';

// void main() {
//   runApp(


// MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//          appBar: AppBar(
//           title: Text("floating action button"),
//         ),
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: Colors.blue,
//         onPressed: (){
//           debugPrint("butona tıklandı");
//         },
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//         tooltip: 'artım',
//         child: Icon(Icons.favorite),
//         ),
//         ),
//     ),
//     );
//   }











// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         body: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               ElevatedButton(
//                 onPressed: () {
//                   print("tıklandı");
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.amber,
//                   elevation: 2,
//                   fixedSize: const Size(300, 50),
//                 ),
//                 child: const Text("Elevated buton"),
//               ),
//               const SizedBox(height: 20),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }




// import 'package:flutter/material.dart';

// void main() {
//   runApp(


// MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         appBar: AppBar(
//           title:Text("eleveted icon buton"),
//         ),
//         body: Center(

//           child: ElevatedButton.icon(
//                 onPressed: () {},
//                 icon: Icon(Icons.delete,color:Colors.black87,),
//                 label: Text("eleveted icon button",),

//           ),
//         ),
//       ),
//     ),
//   );
// }




// import 'package:flutter/material.dart';

// void main() {
//   runApp(


// MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         appBar: AppBar(
//           title:Text(" icon buton"),
//         ),
//         body: Center(

//           child: IconButton(
//             iconSize: 70,//butonun büyüklüğünü belirler
//             color:Colors.deepOrange,
//                 onPressed: () {
//                 print("buton tıklandı");
//                 },
//                 icon:Icon(Icons.add_a_photo,)
//           ),
//         ),
//       ),
//     ),
//   );
// }





// import 'package:flutter/material.dart';

// void main() {
//   runApp(
//     MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         appBar: AppBar(
//           title: Text("icon buton"),
//         ),
//         body: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [

//               ElevatedButton.icon(
//                 onPressed: () {},
//                 icon: Icon(Icons.delete, color: Colors.black87),
//                 label: Text("elevated icon button"),
//               ),

//               SizedBox(height: 20), // butonlar arası boşluk

//               IconButton(
//                 iconSize: 70,
//                 color: Colors.deepOrange,
//                 onPressed: () {
//                   print("buton tıklandı");
//                 },
//                 icon: Icon(Icons.add_a_photo),
//               ),

//             ],
//           ),
//         ),
//       ),
//     ),
//   );
// }



// import 'package:flutter/material.dart';

// void main() {
//   runApp(


// MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         appBar: AppBar(
//           title:Text("outlinedButton"),
//         ),
//         body: Center(

//           child: Container( 
//             color:Colors.deepOrange,
//             height: 100,
//             width: 200,
//             child: OutlinedButton(
//                child: Text("outlined buton",
//                style: TextStyle(color: Colors.black87,fontSize: 25)
//                ),
//                 onPressed: () {},
//           ),
//         ),
//       ),
//     ),
//    ),
//   );
// }








import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("sayaç"),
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
  int sayac = 0;
  @override
  Widget build(BuildContext context) {

    
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(60, 50),
                  backgroundColor: Colors.green,
                ),
                child: Text(
                  "+",
                  style: TextStyle(fontSize: 35),
                ),
                onPressed: () {
                  setState(() {
                    sayac++;
                  });
                },
              ),

              SizedBox(width: 10),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(60, 50),
                  backgroundColor: Colors.red,
                ),
                child: Text(
                  "-",
                  style: TextStyle(fontSize: 35),
                ),
                onPressed: () {
                  setState(() {
                    sayac--;
                  });
                },
              ),
            ],
          ),

          SizedBox(height: 20),

          Text(
            "Sayac: $sayac",
            style: TextStyle(fontSize: 30),
          ),

        ],
      ),
    );
  }
}