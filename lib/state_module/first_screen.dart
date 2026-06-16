import 'package:flutter/material.dart';
import 'second_screen.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("First Screen"),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                _counter--;
              });
            },
            icon: Icon(Icons.remove),
          ),
          IconButton(
            onPressed: () {
              setState(() {
                _counter++;
              });
            },
            icon: Icon(Icons.add),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (context) => SecondScreen(_counter)));
            },
            icon: Icon(Icons.settings),
          ),
        ],
      ),
      body:SingleChildScrollView (
        child: Text("Search from 71 Iimage stock photos, pictures and royalty-free images from iStock. Get iStock exclusive photos, illustrations, and more.")),
    );
  }
}
