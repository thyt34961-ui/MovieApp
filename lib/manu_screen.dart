import 'package:flutter/material.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  @override
  Widget build(BuildContext context) {
    final profile =
     "https://img.freepik.com/premium-vector/avatar-profile-icon-flat-style-female-user-profile-vector-illustration-isolated-background-women-profile-sign-business-concept_157943-38866.jpg?semt=ais_incoming&w=740&q=80";

    return Scaffold(
      appBar: AppBar(
        title: Text("Menu Screen"),
        backgroundColor: Colors.blue,
        
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              ClipOval(
                child: Image.network(
                  profile,
                  width: 150,
                  height: 150,
                  fit: BoxFit.cover,
                ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.dark_mode),
                  title: Text("Change Theme"),
                ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.language),
                  title: Text("Change Language"),
                ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.developer_mode),
                  title: Text("Developers"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}