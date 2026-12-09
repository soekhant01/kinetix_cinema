import 'package:flutter/material.dart';

void main() {
  runApp(const KinetixCinema());
}

class KinetixCinema extends StatelessWidget {
  const KinetixCinema({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),

    );
  }
}

