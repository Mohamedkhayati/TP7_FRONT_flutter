import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screen/login.dart';
import 'screen/dashboard.dart';
import 'screen/studentsscreen.dart';
import 'screen/classscreen.dart';
import 'screen/formationscreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({required this.isLoggedIn, super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: isLoggedIn ? Dashboard() : Login(),
      routes: {
        '/login': (_) => Login(),
        '/students': (_) => StudentScreen(),
        '/class': (_) => ClasseScreen(),
        '/formation': (_) => FormationScreen(),
      },
    );
  }
}