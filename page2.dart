import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Soyisim Sayfası")),
      body: const Center(
        child: Text(
          "Pişkin",
          style: TextStyle(fontSize: 30),
        ),
      ),
    );
  }
}