import 'package:flutter/material.dart';
import 'package:test/views/widgets/hero_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(20.0),
      child: Column(
        children: [
          HeroWidget(),
          Padding(
            padding: EdgeInsetsGeometry.all(20.0),
            child: Text('Welcome Home!'),
          ),
        ],
      ),
    );
  }
}
