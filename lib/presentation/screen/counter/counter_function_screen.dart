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
          CustomActionButtom(
            icon: Icons.plus_one_outlined,
            onPressed: (){
              setState((){
                clickCounter++;
              });
            }
          ),
          const SizedBox( height: 10 ),
          CustomActionButtom(
            icon: Icons.refresh_rounded,
            onPressed: (){
              setState((){
                clickCounter = 0;
              });
            }
          ),
          const SizedBox( height: 10 ),
          CustomActionButtom( 
            icon: Icons.exposure_minus_1_outlined,
            onPressed: (){
              setState((){
                if( clickCounter == 0 ) return;
                clickCounter--;
              });
            }
          )
        ]
      )
    );
  }
}

class CustomActionButtom extends StatelessWidget {

  final IconData icon;
  final VoidCallback? onPressed;
 
  const CustomActionButtom({
    super.key, required this.icon, this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton( 
      shape: CircleBorder(),
      enableFeedback: true,
      elevation: 10,
      onPressed: onPressed, 
      child: Icon( icon));
  }
}