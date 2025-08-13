import 'package:flutter/material.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final _employeeIdController=TextEditingController();
  final _emailController=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
appBar: AppBar(title: Text('Login'),),
body: Center(
  child: Column(
    children: [
TextField(
  controller:_employeeIdController ,
  decoration: InputDecoration(labelText: 'Employee ID'),
  
  ),
  TextField(
  controller: _emailController,
   decoration: InputDecoration(labelText: 'Email ID'),
  ),
  ElevatedButton(onPressed: (){}, 
  child: Text('Sign up'))


    ],
  ),
),

    );
  }
}