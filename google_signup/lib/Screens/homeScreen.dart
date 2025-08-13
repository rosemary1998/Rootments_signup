import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Welcome'),),
      body: Padding(padding: EdgeInsets.all(10),
      child: Column(

        children: [
          ListTile(title: Text('Name'),subtitle: Text(''),),
          ListTile(title: Text('Branch'),subtitle: Text(''),),
          ListTile(title: Text('Designation'),subtitle: Text(''),),
          ListTile(title: Text('Email'),subtitle: Text(''),),
        ],
      ),
      
      
      
      ),
      
      );
  }
}