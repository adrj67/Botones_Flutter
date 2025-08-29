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
7) https://www.youtube.com/watch?v=0Xx33a9x-qM - Botones
8) https://www.youtube.com/watch?v=SF-Nc1tUMQA - Botones II
9) https://www.youtube.com/watch?v=51iRfj8gMWg - Iconos

*/
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title:'Botones App',
      debugShowCheckedModeBanner: false,//desaparece el cartel 'debug' en el angulo superior derecho.
      home: MyHomePage(title: 'Botones'),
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

  //Variables:
  String botonPulsado = 'Ninguno';
  
  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.title} - Scaffold > AppBar", style: TextStyle(color: Colors.white,),
        ),
        backgroundColor: Colors.blue,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'El boton pulsado es: '
              ),
            Text(
              botonPulsado, // Variable
              style: TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.bold,
                fontSize:50,
              )
              ),

            Padding(padding: EdgeInsets.all(20)),
            ElevatedButton(
              onPressed: _elevatedButtomPulsado, 
              style: ElevatedButton.styleFrom(
                elevation: 20,
                backgroundColor: Colors.amber,
                shadowColor: Colors.amberAccent,
                textStyle: TextStyle(
                  color: Colors.black, 
                  fontWeight: FontWeight.bold,
                ),
              ),
              child: Text('ElevatedButtom'),
            ),

            Padding(padding: EdgeInsets.all(10)),// separacion entre botones
            TextButton(
              onPressed: _textButtomPulsado,
              style:TextButton.styleFrom(
                backgroundColor: Colors.green,
                padding:EdgeInsets.all(10),// Tamaño del boton
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50)
                )
              ),
              child: Text('TextButton'),
            ),

            Padding(padding: EdgeInsets.all(10)),
            IconButton(
              onPressed: _iconButtonPulsado, 
              icon: Icon(Icons.accessibility, size:50, color: Colors.blue,),
            ),

            Padding(padding: EdgeInsets.all(10)),
            Ink( //Colorea parte del fondo de la panatalla
              decoration: ShapeDecoration(
                shape: CircleBorder(),
                color: Colors.lightBlue,
              ),
              child: IconButton(
              onPressed: _iconButtonPulsado, 
              icon: Icon(Icons.accessibility, size:50, color: Colors.white,),
            ),
            ),

            Padding(padding: EdgeInsets.all(10)),
            OutlinedButton(
              onPressed: _outlineButtonPulsado, 
              style: OutlinedButton.styleFrom(
                side: BorderSide(
                  color: Colors.deepPurple,
                  style:BorderStyle.solid,
                )
              ),
              child: Text(
                'OutlineButton',
                style: TextStyle(
                  color: Colors.purple
                ),
              ),
            ),

            Padding(padding: EdgeInsets.all(10)),
            CupertinoButton(
              onPressed: _cupertinoButtonPulsado,
              color: Colors.greenAccent,
              child: Text('CupertinoButton'), 
            )

          ],
        ),
      ),
      

      floatingActionButton: FloatingActionButton(
        onPressed: _floatinPulsado,
        tooltip: 'Pulsame',
        backgroundColor: Colors.red,
        child: Icon(Icons.add, color: Colors.white),
        ),
    );
  }

  void _floatinPulsado(){
    _queBoton('flo');
  }

  void _textButtomPulsado(){
    _queBoton('tex');
  }

  void _elevatedButtomPulsado(){
    _queBoton('ele');
  }

  void _iconButtonPulsado(){
    _queBoton('ico');
  }

  void _outlineButtonPulsado(){
    _queBoton('out');
  }

  void _cupertinoButtonPulsado(){
    _queBoton('cup');
  }

  void _queBoton(String boton){
    setState((){
    switch (boton){
      case 'flo':
        botonPulsado='FloatingActionButtom';
        break;
      case 'ele':
        botonPulsado='ElevatedButtom';
        break;
      case 'tex':
        botonPulsado='TextButtom';
        break;
      case 'ico':
        botonPulsado='IconButton';
        break;
      case 'out':
        botonPulsado='OutlineButton';
        break;
      case 'cup':
        botonPulsado='CupertinoButton';
        break;
    }
    });
  }
  
}