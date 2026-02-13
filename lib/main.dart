import 'package:flutter/material.dart';
import 'package:foodlens_ai/themes/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = View.of(context).platformDispatcher.platformBrightness;

    MaterialTheme theme = MaterialTheme();

    return MaterialApp(
      theme: brightness == Brightness.light ? theme.light() : theme.dark(),
      home: Scaffold(body: Center(child: Text('FoodLens AI!'))),
    );
  }
}
