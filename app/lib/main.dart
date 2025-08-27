import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            children: [
              Image.asset(
                "assets/included.jpg",
                height: 200,
                package: 'included_package',
              ),
              Image.asset(
                "assets/overridden.jpg",
                height: 200,
                package: 'overridden_package',
              )
            ],
          ),
        ),
      ),
    );
  }
}
