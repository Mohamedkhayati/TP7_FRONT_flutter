import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../entities/user.dart';
import 'dashboard.dart';
import 'register.dart';

class Login extends StatefulWidget {
  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailCtrl = TextEditingController();
  TextEditingController passwordCtrl = TextEditingController();
  String url = "http://localhost:8081/login"; // For Android emulator

  Future<bool> save() async {
    var res = await http.post(Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'email': emailCtrl.text, 'password': passwordCtrl.text}));

    if (res.statusCode == 200) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Text("Login", style: GoogleFonts.oswald(fontSize: 50, fontWeight: FontWeight.bold)),
                  SizedBox(height: 30),
                  TextFormField(controller: emailCtrl, decoration: InputDecoration(labelText: "Email"), validator: (v) => v!.isEmpty ? "Required" : null),
                  SizedBox(height: 15),
                  TextFormField(controller: passwordCtrl, decoration: InputDecoration(labelText: "Password"), obscureText: true, validator: (v) => v!.isEmpty ? "Required" : null),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        if (await save()) {
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => Dashboard()));
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login failed")));
                        }
                      }
                    },
                    child: Text("LOGIN", style: TextStyle(fontSize: 18)),
                  ),
                  TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Register())), child: Text("No account? Register"))
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}