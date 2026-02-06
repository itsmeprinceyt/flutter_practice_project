import 'package:flutter/material.dart';

import '../../data/notifier.dart';
import '../Pages/welcome_page.dart';

class DrawerWidget extends StatefulWidget {
  const DrawerWidget({super.key});

  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        child: Column(
          children: [
            Container(
              height: 80,
              padding: EdgeInsets.symmetric(horizontal: 20),
              alignment: Alignment.centerLeft,
              child: Text(
                "Finance Pro",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
              ),
            ),
            ListTile(
              leading: Icon(Icons.attach_money),
              title: Text('View my earnings'),
            ),
            ListTile(
              leading: Icon(Icons.money_off),
              title: Text('View my expenses'),
            ),
            ListTile(leading: Icon(Icons.login), title: Text('Sign In')),

            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Log out'),
              onTap: () {
                selectPageNotifier.value = 0;
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return WelcomePage();
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
