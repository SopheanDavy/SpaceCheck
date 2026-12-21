import 'package:flutter/material.dart';

import 'package:space_check/ui/welcome.dart';
void main() {
  runApp(const SpaceCheckApp());
}

class SpaceCheckApp extends StatelessWidget {
  const SpaceCheckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SpaceCheck',
      debugShowCheckedModeBanner: false,
      
      home: const WelcomeScreen(),
    );
  }
}
