import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


import 'dart:async';
import 'package:flutter/services.dart';

import 'Pages/HomePage.dart';
import 'Pages/LoginPage.dart';
// import 'Services/LocalDatabase.dart';



void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  //supabase setup
  await Supabase.initialize(
    url: 'https://nuxptgtplxwyoksjjzrd.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im51eHB0Z3RwbHh3eW9rc2pqenJkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjMzOTUyMTAsImV4cCI6MjA3ODk3MTIxMH0.6UW9VR668_N5U9EEEGuYf3asWjNB5oGSqv_bHfvev5Y',
  );


  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
      routes: {
        '/home': (context) => MyHomePage(title: 'WeTalk EASY MED'),
      },
    );
  }
}

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateBasedOnSession();
  }

  Future<void> _navigateBasedOnSession() async {
    await Future.delayed(Duration(seconds: 2)); // délai pour afficher le splash

    final session = Supabase.instance.client.auth.currentSession;

    if (session != null && session.user != null) {
      // ✅ Session valide : aller à la HomePage
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MyHomePage(title: 'WeTalk EASY MED')),
      );
    } else {
      // ❌ Pas de session : aller à la LoginPage
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/img_noir.png', height: 200),
            SizedBox(height: 20),
            Text("fill data", style: TextStyle(fontSize: 15)),
          ],
        ),
      ),
    );
  }
}
