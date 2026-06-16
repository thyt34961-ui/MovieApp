import 'package:flutter/material.dart';
import 'food_model.dart';

class DetailScreen extends StatelessWidget {
  final Food item;

  const DetailScreen(this.item, {super.key});

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Screen"),
      ),
      body: ListView(
        children: [
          Image.network(
            item.image,
            width: double.maxFinite,
            fit: BoxFit.cover,
          ),

          Card(
            child: ListTile(
              leading: const Icon(Icons.food_bank),
              title: Text(item.title),
            ),
          ),

          Card(
            child: ListTile(
              leading: const Icon(Icons.currency_exchange),
              title: Text("USD ${item.price}"),
            ),
          ),
        ],
      ),
    );
  }
}
