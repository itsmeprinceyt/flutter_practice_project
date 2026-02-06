import 'package:flutter/material.dart';
import 'package:test/data/notifier.dart';
import 'package:test/views/Pages/welcome_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.all(20.0),
        child: ListTile(
          title: Text('Logout'),
          trailing: Icon(Icons.logout),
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
      ),
    );
  }
}
