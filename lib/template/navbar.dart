import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NavBar extends StatelessWidget implements PreferredSizeWidget {
  final String navTitle;
  const NavBar(this.navTitle, {super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.deepPurple[800],
      title: Text(navTitle, style: TextStyle(color: Colors.white)),
      actions: [
        IconButton(
          icon: Icon(Icons.logout, color: Colors.white),
          onPressed: () async {
            final prefs = await SharedPreferences.getInstance();
            await prefs.clear();
            Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
          },
        )
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(60);
}