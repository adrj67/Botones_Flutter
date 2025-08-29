import 'package:flutter/material.dart';

/*
1) https://www.youtube.com/watch?v=wPnrkrTdyiU - inicio + MaterialApp
2) https://www.youtube.com/watch?v=AdgZrko-nlA - Scaffold + AppBar
3) https://www.youtube.com/watch?v=TXgZbcqx98k - floatingActionButton + ButtonAppBar (boton inferior)
4) https://www.youtube.com/watch?v=KjjSYhvKYEI - Drawer + bottomnavigationbar

*/
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title:'ScaffoldApp',
      debugShowCheckedModeBanner: false,//desaparece el cartel 'debug' en el angulo superior derecho.
      home: MyHomePage(title: 'ScaffoldApp home'),
    );
  }
}

class MyHomePage extends StatefulWidget{
 MyHomePage({Key? key, this.title}):super(key:key);

  final String? title;

  @override
  _MyHomePageState createState() => _MyHomePageState();

}

class _MyHomePageState extends State<MyHomePage>{
  Icon _corazon = Icon(Icons.favorite_border, color:Colors.white);
  bool _liked = false;

  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text (
          widget.title!, 
          style:TextStyle(color: Colors.white)),
        actions: [
          IconButton(onPressed: (){_likedChange();}, 
          icon: _corazon, tooltip: 'Favorito',)
        ]

      ),
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              child: Text(
                'Menu Drawer',
                style:TextStyle(
                  color: Colors.red,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              )
            ),
            Text('Enlace 1'),
            Text('Enlace 2'),
            Text('Enlace 3'),
          ],
        )
      ),
      floatingActionButton: FloatingActionButton(
       onPressed:(){_likedChange();},
       backgroundColor: Colors.red,
       child: _corazon,
       //label: Text('Like!', 
       //style:TextStyle(color: Colors.white)), 
      ) ,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
=>     bottomNavigationBar: BottomAppBar(
        color: Colors.blue,
        shape:CircularNotchedRectangle(),
        child: Container(
          height: 50,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children:[
              IconButton(
                onPressed: null,
                icon: Icon(Icons.camera_enhance, color: Colors.white)
                ),
              IconButton(
                onPressed: null,
                icon: Icon(Icons.arrow_back, color: Colors.white)
                )
            ]
          )
        )
=>     ),
    );
  }

  _likedChange() {
    setState((){
       if(_liked){
      _corazon = Icon(Icons.favorite_border, color:Colors.white);
      _liked = false;
    } else {
      _corazon = Icon(Icons.favorite, color:Colors.white);
      _liked = true;
    }
    });
   
  }
}
