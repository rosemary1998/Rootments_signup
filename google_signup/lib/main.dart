import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_signup/Screens/LoginScreen.dart';
import 'package:google_signup/Screens/homeScreen.dart';
import 'package:google_signup/firebase_options.dart';
import 'package:google_signup/services/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
runApp( MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();


}

class _MyAppState extends State<MyApp> {

  Widget _startScreen=Scaffold(body: Center(child: CircularProgressIndicator(),),);
  void initState(){
    super.initState();
    _determineStart();
  }
  Future<void>_determineStart()async{
    final prefs =await SharedPreferences.getInstance();
    final loggedIn = prefs.getBool(AuthService.prefLoggedIn)?? false;
    if(loggedIn && AuthService.currentEmployeeData !=null){
      setState(() {
        _startScreen=HomeScreen();
      });
    }else{
      setState(() {
        _startScreen=Loginscreen();
      });
    }
  }
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
      title: 'Google sign up Demo',
      debugShowCheckedModeBanner: false,
      home:  Loginscreen(
      ),
    );
  }
}
