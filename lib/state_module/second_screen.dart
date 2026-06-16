import 'package:flutter/material.dart';

class SecondScreen extends StatefulWidget {
  // const SecondScreen({super.key});

  int counter;

  SecondScreen(this.counter);

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen> {

  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Second Screen"),
        actions: [
          IconButton(onPressed: (){
            setState(() {
              this.widget.counter--;
            });
          }, icon: Icon(Icons.remove)),
          IconButton(onPressed: (){
            setState(() {
              this.widget.counter++;
            });
          }, icon: Icon(Icons.add)),
        ],
      ),
      body: Center(
        child: Text("Counter: ${this.widget.counter}"),
      ),
    );
  }
}