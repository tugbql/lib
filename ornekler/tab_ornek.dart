import 'package:flutter/material.dart';

class TabOrnek extends StatefulWidget {
  @override
  _TabOrnekState createState() => _TabOrnekState();
}

class _TabOrnekState extends State<TabOrnek>with
SingleTickerProviderStateMixin {
  TabController? tabController;

  @override
  void initState(){
    super.initState();
   tabController = TabController(length: 3, vsync: this);

  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("tab kullanımı"),
        bottom: tabBar(),
      ),
      body: TabBarView(
        children: <Widget>[
          Container(
            color: Colors.grey,
            child: Text(
              "tab-1 sayfası",
              style: TextStyle(fontSize: 30),
            ),
          ),
      
      Container(
        color: Colors.amber
        child: Center(
          child: Text(
            "tab-2 sayfası",
            style: TextStyle(fontSize: 30),
          ),
        ),),
      Container(
        color: Colors.lightGreen,
        child:Center(
          child: Text("tab-3 sayfası",
          style: TextStyle(fontSize: 30),
          ),
        ),
      ),
        ],
        controller: tabController,
        ),
    );
  }

  TabBar tabBar(){
    return TabBar(
      tabs: [
        Tab(icon: Icon(Icons.account_box), text: "tab-1"),
        Tab(icon: Icon(Icons.search), text: "tab-2"),
        Tab(icon: Icon(Icons.home), text: "tab-3"),
      ],
      controller: tabController,
    );
  }
}