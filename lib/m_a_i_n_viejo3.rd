import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/*
1) https://www.youtube.com/watch?v=wPnrkrTdyiU - inicio + MaterialApp
2) https://www.youtube.com/watch?v=AdgZrko-nlA - Scaffold + AppBar
3) https://www.youtube.com/watch?v=TXgZbcqx98k - floatingActionButton + ButtonAppBar (boton inferior)
4) https://www.youtube.com/watch?v=KjjSYhvKYEI - Drawer + bottomnavigationbar
5) https://www.youtube.com/watch?v=s_tlnl2c-m8 - Cupertino + navigation bars 
minuto 9:52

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

  @override
  Widget build (BuildContext context){
   return CupertinoTabScaffold(
    tabBar: CupertinoTabBar(
      backgroundColor: Colors.deepPurple,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home, color: Colors.white,),
          label: 'Home'
          ),
           BottomNavigationBarItem(
          icon: Icon(Icons.supervised_user_circle, color: Colors.white),
          label: 'Mi Cuenta'
          ),
           BottomNavigationBarItem(
          icon: Icon(Icons.assessment, color: Colors.white),
          label: 'Estadistica'
          )
      ],
      ), 
      
    tabBuilder: (context, index){
      switch(index){
        case 0:
          return CupertinoTabView(builder: (context){
            return CupertinoPageScaffold(
              child: Center(
                child: Column(
                  children:[
                    Text('$index: Inicio'),
                  ],
                ),
              ),
            );
          },);
        case 1:
          return CupertinoTabView(builder: (context){
            return CupertinoPageScaffold(
              child: Center(
                child: Column(
                  children:[
                    Text('$index: Mi Cuenta'),
                  ],
                ),
              ),
            );
          },);
        case 2:
          return CupertinoTabView(builder: (context){
            return CupertinoPageScaffold(
              child: Center(
                child: Column(
                  children:[
                    Text('$index: Estadistica'),
                  ],
                ),
              ),
            );
          },);
          default:
          return CupertinoTabView(builder: (context){
            return CupertinoPageScaffold(
              child: Center(
                child: Column(
                  children:[
                    Text('$index: Home'),
                  ],
                ),
              ),
            );
          },);
      }
    });
  }
}
