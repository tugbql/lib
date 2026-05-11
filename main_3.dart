      import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
       colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Ders uygulaması'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});//yapıcı fonksiyon


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
     _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
   return Scaffold()
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body:
      // ödev
      //image.network:network üzerinden görüntü nesnesi çekip kullanabilmeyi sağlar.
       Center(
          child: Image.network(
            "https://picsum.photos/400/300",
            width: 300,
            height: 200,
            fit: BoxFit.cover,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

           //image.network:network üzerinden görüntü nesnesi çekip kullanabilmeyi sağlar.
              Image.network(
                "https://picsum.photos/300/200",
                width: 300,
                height: 200,
                fit: BoxFit.cover,
              ),

              SizedBox(height: 20),

            //circleAvatar: Görüntü nesnesini daire şeklinde göstermek için kullanılır.
              CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(
                  "https://picsum.photos/200",
                ),
              ),

              SizedBox(height: 20),

             //FadeInImage Flutter’da internet üzerinden gelen bir resim yüklenirken geçici bir 
             //resim (placeholder) gösteren widget’tır. Gerçek resim yüklendiğinde yavaşça 
             //(fade efekti ile) görünür.
              FadeInImage.assetNetwork(
                placeholder: "assets/loading.gif",
                image: "https://picsum.photos/250/150",
                width: 250,
                height: 150,
                fit: BoxFit.cover,
              ),
            ],
          ),
        ),

        //circleAvatar: Görüntü nesnesini daire şeklinde göstermek için kullanılır.
       // circleAvatar







  

      // Column(
      //   children: [
      //     Expanded(child: Row(
      //       children: [
      //         SizedBox(width: 20,),
      //         Expanded(child: Image.asset("assets/images/ballica.jpg",
      //         fit: BoxFit.cover,
      //          ),
      //         ),
      //         SizedBox(width: 20,),
      //         Expanded(child: Image.asset("assets/images/ballica.jpg", fit: BoxFit.cover,),
      //         ),
      //       ],
      //      ),
      //     ),
      //   ],
      // ),

// SingleChildScrollView(
//         child: Padding(padding: const EdgeInsets.all(15.0),
//         child: Column(
//           children: [
//             Container(
//               decoration: BoxDecoration(
//                 color: Colors.blue
//               ),
//               child: AspectRatio(aspectRatio: 16.0/9.0,
//               child: Image.asset("assets/images/ballica.jpg",
//               fit: BoxFit.cover),
//               ),

//             ),
//             const SizedBox(height: 15),

//             Container(
//             decoration: BoxDecoration(
//             color: Colors.blue
//             ),
//               child: AspectRatio(aspectRatio: 4.0/3.0,
//               child: Image.asset("assets/images/ballica.jpg",
//               fit: BoxFit.cover,),
//               ),
//             ),
//           ],
//          ),
//        ),
//       ),

      // Padding(padding: const EdgeInsets.all(15.0),
      // child: Column(children: [
      //   Expanded(
      //     flex: 4,
      //     child: Container(
      //       color: Colors.grey,
      //       child: Center(child: Text("Yaren", style: TextStyle(fontSize: 30.0, color: Colors.red))),
      //     ),
      //    ),
      //    SizedBox(height: 10.0,),

      //    Expanded(
      //     flex: 3,
      //     child: Container(
      //       color: Colors.blue,
      //       child: Center(
      //         child: Text("Özyalçın", style: TextStyle(fontSize: 30.0, color: Colors.red),
      //         ),
      //       ),
      //     ),
      //    ),
      //    SizedBox(height: 10.0,),
      //    Expanded(
      //     flex: 2,
      //     child: Container(
      //       color: Colors.lightGreen,
      //       child: Center(
      //         child: Text("Erzincan", style: TextStyle(fontSize: 30.0, color: Colors.red),),
      //       ),
      //     ),
      //    ),
      //    SizedBox(height: 10.0,),
      //    Expanded(
      //     flex: 1,
      //     child: Container(
      //       color: Colors.deepPurple,
      //       child: Center(
      //         child: Text("flutter Kodluyoruz", style: TextStyle(fontSize: 30.0, color: Colors.red
      //           ),
      //          ),
      //         ),
      //     ),
      //    ),
      //   ],
      //  ),
      // ),

    //   Padding(
    //     padding: const EdgeInsets.all(15.0),
    //     child: Row(
    //       mainAxisAlignment: MainAxisAlignment.center,
    //       children: [
    //         Expanded(
    //           child: Container(
    //             color: Colors.grey,
    //             child: Center(
    //               child: Text("Yaren",
    //               style: TextStyle(color: Colors.red,fontSize: 30),
    //               ),
    //             ),
    //           ),
    //         ),

    //         SizedBox(width: 10.0,),

    //         Expanded(
    //       child: Container(
    //       color: Colors.blue,
    //       child: Center(child: 
    //       Text("Özyalçın",
    //       style: TextStyle(color: Colors.red, fontSize: 30.0),
    //       ),
    //      ),
    //     ),
    //   ),

    //   SizedBox(width: 10.0),

    //         Expanded(
    //     child: Container(
    //       color: Colors.lightGreen,
    //       child: Center(child: 
    //       Text("24",
    //       style: TextStyle(color: Colors.red, fontSize: 30.0),
    //       ),
    //       ),
    //      ),
    //     ),
    //    ],
    //   ),
    //  ),

    //   Padding(
    //     padding: const EdgeInsets.all(15.0),
    //     child: Column(
    //       mainAxisAlignment: MainAxisAlignment.center,
    //       children: [
    //         Expanded(
    //           child: Container(
    //             color: Colors.grey,
    //             child: Center(
    //               child: Text("Yaren",
    //               style: TextStyle(color: Colors.red,fontSize: 30),
    //               ),
    //             ),
    //           ),
    //         ),

    //         SizedBox(height: 10.0,),

    //         Expanded(
    //       child: Container(
    //       color: Colors.blue,
    //       child: Center(child: 
    //       Text("Özyalçın",
    //       style: TextStyle(color: Colors.red, fontSize: 30.0),
    //       ),
    //      ),
    //     ),
    //   ),

    //   SizedBox(height: 10.0),

    //         Expanded(
    //     child: Container(
    //       color: Colors.lightGreen,
    //       child: Center(child: 
    //       Text("24",
    //       style: TextStyle(color: Colors.red, fontSize: 30.0),
    //       ),
    //       ),
    //      ),
    //     ),
    //    ],
    //   ),
    //  ),

      //     child: Center(
      //       child: Text("Contanier Kullanıyorum",
      //       style: TextStyle(
      //         color: Colors.black,
      //         fontSize: 25.0,
      //         fontWeight: FontWeight.bold
      //         ),
      //       ),
      //     ),
      //   ),
      // ),

      // IntrinsicHeight(
      //   child: Row(
      //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //     children: <Widget>[
      //       Expanded(child: Container(
      //         margin: EdgeInsets.all(4),
      //         color: Colors.red,
      //         child: Column(
      //           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //           children: <Widget>[
      //             FadeInImage.assetNetwork(
      //               placeholder: "assets/images/ballica.jpg", 
      //               image: "assets/images/ballica.jpg"),
      //               Text("fadeInImage"),
      //           ],
      //         ),
      //       ),
      //       )
      //     ],
      //   ),
      // ),


      // Container(
      //   color: Colors.red,
      //   margin: EdgeInsets.all(50.0),
      //   padding: EdgeInsets.all(20.0),
      //   child: Text("Merhaba"),
      // ),

//------ödev----
// Column(
//   children: [
//     Container(
//       width: 300,
//       height: 150,
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.centerLeft,
//           end: Alignment.centerRight,
//           colors: [
//             Colors.yellow,
//             Colors.red,
//           ],
//         ),
//       ),
//     ),

//     SizedBox(height: 30), // araya boşluk koyduk

//     Container(
//       width: 300,
//       height: 200,
//       decoration: BoxDecoration(
//         border: Border.all(
//           color: Colors.green,
//           width: 5,
//         ),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey,
//             offset: Offset(5, 5),
//             blurRadius: 10,
//           ),
//         ],
//         image: DecorationImage(
//           image: AssetImage("assets/images/ballica.jpg"),
//           fit: BoxFit.cover,
//         ),
//       ),
//     ),
//   ],
// ),

      // Center(
      //   child: Image.asset(
      //     "assets/images/ballica.jpg",
      //     width: 150,
      //   ),
      // ),


      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}



