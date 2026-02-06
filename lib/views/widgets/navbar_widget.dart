import 'package:flutter/material.dart';
import 'package:test/data/notifier.dart';

class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectPageNotifier,
      builder: (context, value, child) {
        return NavigationBar(
          destinations: [
            NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.person), label: 'User'),
          ],
          selectedIndex: value,
          onDestinationSelected: (int page) {
            selectPageNotifier.value = page;
          },
        );
      },
    );
  }
}
