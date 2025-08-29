import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/*
LISTA REPRODUCCION
https://www.youtube.com/playlist?list=PLkVpKYNT_U9frI8-qia9vN3k-V7huavBB

1) https://www.youtube.com/watch?v=wPnrkrTdyiU - inicio + MaterialApp
2) https://www.youtube.com/watch?v=AdgZrko-nlA - Scaffold + AppBar
3) https://www.youtube.com/watch?v=TXgZbcqx98k - floatingActionButton + ButtonAppBar (boton inferior)
4) https://www.youtube.com/watch?v=KjjSYhvKYEI - Drawer + bottomnavigationbar
5) https://www.youtube.com/watch?v=s_tlnl2c-m8 - Cupertino + navigation bars 
minuto 10:30


*/
void main() {
  runApp(MyApp());//(const MyApp());
}

class MyApp extends StatelessWidget{
  
  //const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp( //  CupertinoApp
      title:'ScaffoldApp',
      debugShowCheckedModeBanner: false,//desaparece el cartel 'debug' en el angulo superior derecho.
      home: MyHomePage(title: 'ScaffoldApp home'),
    );
  }
}

class MyHomePage extends StatefulWidget{
 const MyHomePage({super.key, this.title});

  final String? title;

  @override
  _MyHomePageState createState() => _MyHomePageState();

}

class _MyHomePageState extends State<MyHomePage>{

  @override
  Widget build (BuildContext context){
   return CupertinoPageScaffold(
    child: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [ //children: <Widget> [
          Text('Cupertino App',
          style: TextStyle(
            decoration: TextDecoration.none,
            fontSize: 20,
          ),)
        ],
      ),
      ),
      navigationBar: CupertinoNavigationBar(
        //backgroundColor: CupertinoColors.activeBlue,
        backgroundColor: Colors.blue,
        leading: Icon(
          Icons.arrow_back_ios,
          color: Colors.white,
        ),
        middle: Text(
          'Titulo de pagina',
          style:TextStyle(
            color: Colors.white,
          ),
        ),
        trailing: Icon(
          Icons.shopping_bag,
          color: Colors.white,
        ),
      ),
    );
   
  }
}
