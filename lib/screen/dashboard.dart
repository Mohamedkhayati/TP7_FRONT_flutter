import 'package:flutter/material.dart';
import 'package:tp70/template/navbar.dart';

class Dashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: NavBar('Dashboard'),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(decoration: BoxDecoration(color: Colors.deepPurple), child: Text('Menu', style: TextStyle(color: Colors.white, fontSize: 24))),
            ListTile(leading: Icon(Icons.person), title: Text('Étudiants'), onTap: () => Navigator.pushNamed(context, '/students')),
            ListTile(leading: Icon(Icons.class_), title: Text('Classes'), onTap: () => Navigator.pushNamed(context, '/class')),
            ListTile(leading: Icon(Icons.school), title: Text('Formations'), onTap: () => Navigator.pushNamed(context, '/formation')),
          ],
        ),
      ),
      body: Center(child: Text("Welcome to School Management!", style: TextStyle(fontSize: 24))),
    );
  }
}