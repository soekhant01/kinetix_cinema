import 'package:flutter/material.dart';

import 'routing/router.dart';

void main() {
  runApp(const KinetixCinema());
}

class KinetixCinema extends StatelessWidget {
  const KinetixCinema({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}
