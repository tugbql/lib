import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget{
  @override 
  Widget build(BuildContext context){
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("kartlar"),),
        body: MyStatelessWidget(),
      ),
    );
  }
}
class MyStatelessWidget extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return Center(
      child: Card(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const ListTile(
              leading: Icon(Icons.album),
              title: Text('Konser bileti'),
              subtitle: Text('Bu akşamki konsere bilet satın almak ister misin?'),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: <Widget>[
                  ElevatedButton(
                onPressed: () {
                print("evet");
                   },
               child: Text("Evet"),
               ),
                  const SizedBox(width: 8),
                  TextButton(
                    child: const Text('hayır'),
                    onPressed: (){},
                  ),
                  const SizedBox(width: 8),
                ],
              ),
          ],
        ),
      ),
    );
  }
}