import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/screen/counter/counter_function_screen.dart';

void main(){
  return runApp( MyClass() );
}

class MyClass extends StatelessWidget
{
  const MyClass({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.amber,
      ),
      home: CounterFunctionScreen(),
    );
  }

}