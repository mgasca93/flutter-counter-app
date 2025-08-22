import 'package:flutter/material.dart';

class CounterScreen extends StatelessWidget
{
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Counter Screen'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children:[
            Text('0', style: TextStyle( fontSize: 160, fontWeight: FontWeight.w100 )),
            Text('Click', style: TextStyle( fontSize: 16, fontWeight: FontWeight.w300))
          ]
        )
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton( onPressed: (){}, child: Icon( Icons.plus_one )),
          SizedBox( height: 10 ),
          FloatingActionButton( onPressed: (){}, child: Icon( Icons.refresh_outlined )),
          SizedBox( height: 10 ),
          FloatingActionButton( onPressed: (){}, child: Icon( Icons.exposure_minus_1_outlined))
        ]
      )
    );
  }
  
}