import 'package:flutter/material.dart';

class CounterScreen extends StatelessWidget{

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
          children: [
            Text('0', style: TextStyle(fontSize: 160, fontWeight: FontWeight.w100)),
            Text('Clicks', style: TextStyle(fontSize: 16))
          ]
        )
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(onPressed:   (){}, child: Icon(Icons.refresh_rounded)),
          SizedBox(height: 10),
          FloatingActionButton(onPressed: (){}, child: Icon( Icons.plus_one_rounded )),
          SizedBox(height: 10),
          FloatingActionButton(onPressed: (){}, child: Icon( Icons.exposure_minus_1_rounded )),
        ]
      )
    );
  }

}