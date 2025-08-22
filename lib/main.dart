import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/screen/counter/counter_screen.dart';

void main(){
  return runApp( MyClass() );
}

class MyClass extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: CounterScreen()
    );
  }

}