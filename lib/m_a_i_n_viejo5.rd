import 'dart:io';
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
6) https://www.youtube.com/watch?v=poyYk2yApAE - deteccion de plataforma para elejir diseño ios/android
minuto 5:35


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
      home: MyHomePage(title: 'Deteccion de Plataforma'),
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
  int _elementoSeleccionado = 0;
  String textoAlVisualizar = '0 : Home';

  @override
  Widget build (BuildContext context){
    return Platform.isIOS ? cupertino() : material();
    // Para probar si anda podemos usar Platform.isAndroid
  }

  Widget material(){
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

      body: Center(
        child: Column (
          mainAxisAlignment: MainAxisAlignment.center,
          children:[
            Text(textoAlVisualizar,
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            )
            )
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
       onPressed:(){_likedChange();},
       backgroundColor: Colors.red,
       icon: _corazon,
       label: Text('Like!', 
       //style:TextStyle(color: Colors.white)), 
      ) ,
      //floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blue,
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home,
              color: Colors.white,
            ),
            label:'Home'
            ),
            BottomNavigationBarItem(
            icon: Icon(
              Icons.supervised_user_circle,
              color: Colors.white,
            ),
            label:'Mi cuenta'
            ),
            BottomNavigationBarItem(
            icon: Icon(
              Icons.assessment,
              color: Colors.white,
            ),
            label:'Estadisticas'
            )
          ],
          currentIndex: _elementoSeleccionado,
          onTap: _itemPulsado,// accion al seleccionar boton
        ),

    );
  }

  Widget cupertino(){
    return CupertinoPageScaffold(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Aplicacion barra navegacion Cupertino',
            style:TextStyle(
              decoration: TextDecoration.none,
              fontSize:20
            ),)
          ],
        ),
        ),
        navigationBar: CupertinoNavigationBar(
          backgroundColor: Colors.blue,
          leading:Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
          ),
          middle: Text(
            widget.title!,
            style: TextStyle(color: Colors.white),
          ),
          trailing: Icon(
            Icons.shopping_bag,
            color:Colors.white,
          )
        )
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

  void _itemPulsado(int index){
    setState((){
      _elementoSeleccionado = index;
      switch(_elementoSeleccionado){
        case 0:
          textoAlVisualizar = '$_elementoSeleccionado : Home';
          break;
        case 1:
          textoAlVisualizar = '$_elementoSeleccionado : Mi Cuenta';
          break;
        case 2:
          textoAlVisualizar = '$_elementoSeleccionado : Estadistica';
          break;
      }
    });
  }
}