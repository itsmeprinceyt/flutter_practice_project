import 'package:flutter/material.dart';

class HeroWidget extends StatelessWidget {
  const HeroWidget({super.key});

  @override
  Widget build(BuildContext contet) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.0),
      child: Image.asset('assets/images/cat.jpg'),
    );
  }
}
