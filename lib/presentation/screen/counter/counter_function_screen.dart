import 'package:flutter/material.dart';

class CounterFunctionScreen extends StatefulWidget
{
  const CounterFunctionScreen({super.key});

  @override
  State<CounterFunctionScreen> createState() => _CounterFunctionScreenState();
}

class _CounterFunctionScreenState extends State<CounterFunctionScreen> {

  int clickCounter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Counter Screen'),
        centerTitle: true,
        leading: IconButton(
          icon: Icon( Icons.refresh_outlined ),
          onPressed: () {
            setState((){
              clickCounter = 0;
            });
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children:[
            Text('$clickCounter', style: TextStyle( fontSize: 160, fontWeight: FontWeight.w100 )),
            Text('Click', style: TextStyle( fontSize: 16, fontWeight: FontWeight.w300))
          ]
        )
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton( onPressed: (){
            setState((){
              clickCounter++;});
          }, child: Icon( Icons.plus_one )),
          SizedBox( height: 10 ),
          FloatingActionButton( onPressed: (){
            setState((){
              clickCounter = 0;
            });
          }, child: Icon( Icons.refresh_outlined )),
          SizedBox( height: 10 ),
          FloatingActionButton( onPressed: (){
            setState((){
              if( clickCounter == 0) return;
              clickCounter--;
            });
          }, child: Icon( Icons.exposure_minus_1_outlined))
        ]
      )
    );
  }
}