import 'package:flutter/material.dart';

class TabPageControllerKullanimi extends StatefulWidget {
  @override
  _TabPageControllerKullanimiState createState() =>
      _TabPageControllerKullanimiState();
}

class _TabPageControllerKullanimiState extends State<TabPageControllerKullanimi> {
  TabController? imagesController;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Stack(
        alignment: AlignmentDirectional.bottomCenter,
        children: [
          TabBarView(
            controller: imagesController,
            children: [
              Image.asset(
                "images/1.jpg",
              ),
              Image.asset(
                "images/2.jpg",
              ),
              Image.asset(
                "images/4.jpg",
              ),
            ],
          ),
          Center(
            child: Container(
              margin: EdgeInsets.only(top: 200),
              child: TabPageSelector(
                controller: imagesController,
                selectedColor: Colors.red,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}