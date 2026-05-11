import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int sayac = 0;
  @override
  Widget build(BuildContext context) {



    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("icon buton"),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      fixedSize: const Size(100, 50),
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                      ),
                    ),
                    child: const Text(
                      "+",
                      style: TextStyle(fontSize: 35),
                    ),
                    onPressed: () {
                      setState(() {
                        sayac++;
                      });
                    },
                  ),

                  const SizedBox(width: 10),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      fixedSize: const Size(100, 50),
                      backgroundColor: Colors.red,
                       shape: RoundedRectangleBorder(
                      ),
                    ),
                    child: const Text(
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

              const SizedBox(height: 20),

              Text(
                "text",
                style: const TextStyle(fontSize: 30),
              ),

            ],
          ),
        ),
      ),
    );
  }
}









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
//                    Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         fixedSize: Size(30, 50),
//                         backgroundColor: Colors.green),
//               child: Text("+",
//               style: TextStyle(fontSize: 35),
//               ),
//               onPressed: () {
//                     ),

//                     SizedBox(
//                       width: 10,
//                     )
                     
//                ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   fixedSize: Size(30,50),
//                   backgroundColor: Colors.red),
//                   child: Text("-",
//                   style: TextStyle(fontSize: 35),
//                   ),
//                   onPressed: () {
//                     setState(() {
//                       sayac--;
//                     });
//                   },
//                 ),
//                   ],
//                ),
//                SizedBox(
//                 height: 20,
//                ),

//                Row(
//                 children: [
//                   "sayac: $sayac",
//                 style: TextStyle(fontSize: 30),
//                   ),
//                 ],
//                ),
            
            
//   );
// }
